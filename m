From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgbackup: 1.2.7 -> 1.2.8
Date: Sat, 30 Mar 2024 17:12:10 +0000
Message-ID: <300134.rc1545463506@nixpkgs.nixlore.dev>
In-Reply-To: <300134.rc1545283336@nixpkgs.nixlore.dev>
References: <300134@nixpkgs.nixlore.dev> <300134.rc1545283336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300134#discussion_r1545463506
X-GitHub-Login: bjornfor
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

Then I think it should be a separate PR, so that we can backport the version update to stable.
