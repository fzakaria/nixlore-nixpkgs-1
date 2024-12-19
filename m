From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.32.08 -> 6.34.00
Date: Thu, 19 Dec 2024 02:09:48 +0000
Message-ID: <342062.rc1891042750@nixpkgs.nixlore.dev>
In-Reply-To: <342062.rc1890910797@nixpkgs.nixlore.dev>
References: <342062@nixpkgs.nixlore.dev> <342062.rc1890910797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342062#discussion_r1891042750
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -81,37 +81,37 @@ stdenv.mkDerivation rec {
>      pkg-config
>      git
>    ];
> -  propagatedBuildInputs = [ nlohmann_json ];

How did you get this error? The thing is that `nlohmann_json` is only a dependency when you're explicitly requiring the `REve` component. See also: https://github.com/root-project/root/pull/16703 You're using that? If not, but you still get the error, it's a bug in ROOT.

If you *are* using REve but you get this error, then can this be fixed by specifying `nlohmann_json` as an input for your project?

In other words, `nlohmann_json` is only an optional propagated dependency when one uses REve, which is not very common. Therefore I was thinking it is not always worth to propagate this input.
