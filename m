From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Tue, 08 Oct 2024 18:58:33 +0000
Message-ID: <347222.rc1792366875@nixpkgs.nixlore.dev>
In-Reply-To: <347222.rc1792264482@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.rc1792264482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1792366875
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
> @@ -0,0 +1,396 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "zen-browser";
> +    repo = "desktop";
> +    rev = version;
> +    leaveDotGit = true;
> +    fetchSubmodules = true;
> +    hash = "sha256-PMafouipLdd7fYVPUEoZsJxH+XJLt+BhsLW0aQL394Y=";

I used some creative problem solving for this one.  I got rid of `leaveDotGit`, but then right at the beginning of the `preConfigure` phase, initialize a git repo and commit all files in the tree. This should basically be the equivalent of what `leaveDotGit` would've had, except missing history and tags obviously, but it should work for our use-case.

I'm currently waiting for it to build on `x86_64-linux` with that latest change.
