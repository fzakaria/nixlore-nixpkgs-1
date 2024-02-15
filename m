From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typos-lsp: init at 0.1.12
Date: Thu, 15 Feb 2024 14:38:45 +0000
Message-ID: <289022.rc1491117805@nixpkgs.nixlore.dev>
In-Reply-To: <289022.patch.cba91a90cc09@nixpkgs.nixlore.dev>
References: <289022@nixpkgs.nixlore.dev> <289022.patch.cba91a90cc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289022#discussion_r1491117805
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typos-lsp/package.nix b/pkgs/by-name/ty/typos-lsp/package.nix

How did you format this file? If you use `nixpkgs-fmt` you'll get something like this:

```nix
{ lib
, rustPlatform
, fetchFromGitHub
}:
rustPlatform.buildRustPackage rec {
  pname = "typos-lsp";
  version = "0.1.12";

  src = fetchFromGitHub {
    owner = "tekumara";
    repo = pname;
    rev = "v${version}";
    hash = "sha256-LzemgHVCuLkLaJyyrJhIsOOn+OnYuiJsMSxITNz6R8g=";
  };

  cargoHash = "sha256-LFRg/Y/nudrdPw/o3WUH6aM+ThE8N/HII5J0Ikid8GI=";

  meta = with lib; {
    description = "Source code spell checker";
    homepage = "https://github.com/tekumara/typos-lsp";
    changelog = "https://github.com/tekumara/typos-lsp/blob/${src.rev}/CHANGELOG.md";
    license = licenses.mit;
    maintainers = with maintainers; [ tarantoj ];
  };
}
```
