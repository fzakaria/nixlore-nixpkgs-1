From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: 1.2.7 -> 1.2.8
Date: Sat, 30 Mar 2024 18:53:31 +0000
Message-ID: <300134.rc1545478175@nixpkgs.nixlore.dev>
In-Reply-To: <300134.rc1545283336@nixpkgs.nixlore.dev>
References: <300134@nixpkgs.nixlore.dev> <300134.rc1545283336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300134#discussion_r1545478175
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
> @@ -15,41 +15,31 @@
> [...]
>      # sandbox does not support setuid/setgid/sticky bits
>      substituteInPlace src/borg/testsuite/archiver.py \
> -      --replace "0o4755" "0o0755"
> +      --replace-fail "0o4755" "0o0755"
>    '';
>  
> -  nativeBuildInputs = with python.pkgs; [
> +  build-system = with python.pkgs; [

I'll split it into two commits so we can backport one of them if that's desired.
