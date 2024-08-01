From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] analyzeMFT: init at 4.0.0
Date: Thu, 01 Aug 2024 20:57:58 +0000
Message-ID: <331325.rc1700852585@nixpkgs.nixlore.dev>
In-Reply-To: <331325.patch.7734552579fe@nixpkgs.nixlore.dev>
References: <331325@nixpkgs.nixlore.dev> <331325.patch.7734552579fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331325#discussion_r1700852585
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/analyzeMFT/default.nix b/pkgs/tools/security/analyzeMFT/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "analyzeMFT";
> +  version = "4.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "rowingdude";
> +    repo = "analyzeMFT";
> +    rev = "b6ed04faaf0210708fde75488d4399a1a6bd4822";
> +    hash = "sha256-DeEHGlP0o9zSCPA4bERVpkgesPIF9Ln2ET8cVmYk3HY=";

You should either use the tagged "stable" version:

```suggestion
  version = "4.0";

  src = fetchFromGitHub {
    owner = "rowingdude";
    repo = "analyzeMFT";
    rev = "v${version}";
    hash = "sha256-uZxNW/+BPEZRp/XOlBoDCI4KozQ0svS3OSrR73GmDTg=";
```

(but I have a test failure while building)

or use an arbitrary commit, but with the correct "version" field:

```suggestion
  version = "2.0.4-unstable-2024-05-01";

  src = fetchFromGitHub {
    owner = "rowingdude";
    repo = "analyzeMFT";
    rev = "b6ed04faaf0210708fde75488d4399a1a6bd4822";
    hash = "sha256-DeEHGlP0o9zSCPA4bERVpkgesPIF9Ln2ET8cVmYk3HY=";
```

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
