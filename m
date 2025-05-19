From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: update patches, add `gamemode` to `propagatedBuildInputs`
Date: Mon, 19 May 2025 12:26:06 +0000
Message-ID: <408450.rc2095595324@nixpkgs.nixlore.dev>
In-Reply-To: <408450.rc2095377806@nixpkgs.nixlore.dev>
References: <408450@nixpkgs.nixlore.dev> <408450.rc2095377806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408450#discussion_r2095595324
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bottles-unwrapped/warn-unsupported.patch b/pkgs/by-name/bo/bottles-unwrapped/warn-unsupported.patch
> @@ -15,15 +15,15 @@ index 79bf0d72..e3a15cb5 100644
> [...]
>  +            bugtracker_url = "github.com/NixOS/nixpkgs/issues"
> ++
> 
>               error_dialog = Adw.AlertDialog.new(
>                   _("Unsupported Environment"),
>  -                f"{body} <a href='https://{download_url}' title='https://{download_url}'>{download_url}.</a>",
> -+                f"{body} <a href='https://{bugtracker_url}' title='https://{bugtracker_url}'>{bugtracker_url}.</a>",
> ++                f"{body} <a href='https://{bugtracker_url}' title='https://{bugtracker_url}'>{bugtracker_url}.</a> \nThis warning can be disabled by overriding the package: `(pkgs.bottles.override {{ removeWarningPopup = false; }})`",

My bad, thanks for letting me know! I've opened https://github.com/NixOS/nixpkgs/pull/408701 to fix this.
