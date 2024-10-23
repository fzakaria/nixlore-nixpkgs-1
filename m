From: "Deliganli" <Deliganli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsts: init 5.0.3
Date: Wed, 23 Oct 2024 09:23:37 +0000
Message-ID: <344604.c2431452206@nixpkgs.nixlore.dev>
In-Reply-To: <344604@nixpkgs.nixlore.dev>
References: <344604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344604#issuecomment-2431452206
X-GitHub-Login: Deliganli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to @dotlambda and @kczulko , I managed to further narrow down the issues. Packaging works If 2 entries below in `package-lock.json` removed;
```json
    "node_modules/libsaml/@xmldom/xmldom^0.8.4": {},
    "node_modules/libsaml/node_modules/xmldom": {
      "resolved": "node_modules/libsaml/@xmldom/xmldom^0.8.4",
      "link": true
    }
```
This below worked for me. 
```nix
{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
}:
buildNpmPackage rec {
  pname = "gsts";
  version = "5.0.4";
  npmDepsHash = "sha256-Qu25fI18xeyzSxnM2jqUn3GrjW+KQBlyek4bJg+3DNY=";
  dontNpmBuild = true;

  env.PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";

  src = fetchFromGitHub {
    owner = "ruimarinho";
    repo = "gsts";
    rev = "v${version}";
    hash = "sha256-8B9Gf1nxdyj4JecCCJiPq7Zr+teITlCpY+m0yBo5UnA";
  };

  postPatch = ''
    cp ${./package-lock.json} package-lock.json
  '';

  meta = with lib; {
    description = "Obtain and store AWS STS credentials to interact with Amazon services by authenticating via G Suite SAML.";
    homepage = "https://github.com/ruimarinho/gsts";
    license = licenses.mit;
  };
}
```

Note that `package-lock.json` is product of command below;
```bash
jq 'del(.packages.["node_modules/libsaml/node_modules/xmldom","node_modules/libsaml/@xmldom/xmldom^0.8.4"])' package-lock.json
```
