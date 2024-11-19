From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Tue, 19 Nov 2024 17:25:14 +0000
Message-ID: <356796.rc1848772670@nixpkgs.nixlore.dev>
In-Reply-To: <356796.rc1845659405@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev> <356796.rc1845659405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#discussion_r1848772670
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,23 +1,32 @@
> [...]
>    imports = [
> -    (mkRemovedOptionModule [ "security" "apparmor" "confineSUIDApplications" ] "Please use the new options: `security.apparmor.policies.<policy>.enable'.")
> -    (mkRemovedOptionModule [ "security" "apparmor" "profiles" ] "Please use the new option: `security.apparmor.policies'.")
> +    (mkRemovedOptionModule [
> +      "security"
> +      "apparmor"
> +      "confineSUIDApplications"
> +    ] "Please use the new options: `security.apparmor.policies.<policy>.enable'.")

Completely right, i missed that one. It is doc, so everything worked, but it should say state of course. That was the only missed doc of that refactor afaict. Fixed.
