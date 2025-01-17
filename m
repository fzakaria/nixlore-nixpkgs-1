From: "mtpham99" <mtpham99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanobench: init at 4.3.11
Date: Fri, 17 Jan 2025 12:12:40 +0000
Message-ID: <374269.rc1920104140@nixpkgs.nixlore.dev>
In-Reply-To: <374269.rc1918958689@nixpkgs.nixlore.dev>
References: <374269@nixpkgs.nixlore.dev> <374269.rc1918958689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374269#discussion_r1920104140
X-GitHub-Login: mtpham99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobench/package.nix b/pkgs/by-name/na/nanobench/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nanobench";
> +  version = "4.3.11";
> +
> +  src = fetchFromGitHub {

> Can we add an automatic package update script using nixpkgs-update? It should work in this case with GitHub (needs testing using nixpkgs-update <program_name> : manually downgrade the version number and let `nixpkgs-update <program_name>` update the version and hash). See [documentation](https://nix-community.github.io/nixpkgs-update/).
>
> ```
> passthru.updateScript = nix-update-script { };
> ```
I read the documentation and am trying to test this locally, but I am not sure if I am doing it correctly.

Since this is a new package, I am mimicking an "upstream nixpkgs" locally (call this repo A) with nanobench v4.3.10 (outdated version) committed. I cloned repo A to be my "local checkout of nixpkgs" (call this repo B) and set the "upstream remote" as repo A. I ran **`nixpkgs-update update "nanobench 4.3.10 4.3.11"`**. It appears to run successfully and the diff output shows the **correct new version and hash, but no commit is made. Isn't it supposed to commit the update?**

I attached my output of the `nixpkgs-update update ...` command.

[nixpkgs-update-nanobench-test.log](https://github.com/user-attachments/files/18454099/nixpkgs-update-nanobench-test.log)
