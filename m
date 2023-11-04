From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gita: 0.11.9 -> 0.16.6.1
Date: Sat, 04 Nov 2023 20:46:16 +0000
Message-ID: <264155.rc1382456805@nixpkgs.nixlore.dev>
In-Reply-To: <264155.rc1382408798@nixpkgs.nixlore.dev>
References: <264155@nixpkgs.nixlore.dev> <264155.rc1382408798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264155#discussion_r1382456805
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gita/default.nix b/pkgs/applications/version-management/gita/default.nix
> @@ -26,22 +26,8 @@ buildPythonApplication rec {
> [...]
> -    pytest
> -  ];
> -
> -  checkPhase = ''
> -    git init
> -    pytest tests
> -  '';
> +  # 3 of the tests are failing

Here is the case with the previous fix postUnpack: https://paste.gurkan.in/smooth-corgi.txt
Here is the case without: https://paste.gurkan.in/nice-wallaby.txt

(it failed to find the substitution which I assume is not valid for the new version, but nevertheless I didn't understand what was the fail reason exactly, but some substition is needed?)
