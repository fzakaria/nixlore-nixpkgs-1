From: "UnixJunkie" <UnixJunkie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wmstickynotes
Date: Tue, 26 Nov 2024 18:57:29 +0000
Message-ID: <357217.c2501704348@nixpkgs.nixlore.dev>
In-Reply-To: <357217@nixpkgs.nixlore.dev>
References: <357217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357217#issuecomment-2501704348
X-GitHub-Login: UnixJunkie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I'll try your solution.

In terms of alternatives, try them, then you will feel that wmstickynotes
was amazing at doing the job.

On Mon, Nov 25, 2024 at 9:30 PM Leah Amelia Chen ***@***.***>
wrote:

> Since I'm not exactly sure of the utility of this beyond a select few —
> seriously there are so many modern alternatives — I'm not making a PR for
> this but you can take the derivation if you need to (perfectly PR-ready if
> you decide to PR it yourself)
>
> {
>   lib,
>   stdenv,
>   fetchzip,
>   pkg-config,
>   gtk2,
>   versionCheckHook,}:stdenv.mkDerivation (finalAttrs: {
>   pname = "wmstickynotes";
>   version = "0.7";
>
>   src = fetchzip {
>     url = "mirror://sourceforge/wmstickynotes/wmstickynotes-${finalAttrs.version}.tar.gz";
>     hash = "sha256-F/eukXXOCBP4zzoIJxmK1ufWunxgPeep7lsWmT055PI=";
>   };
>
>   nativeBuildInputs = [ pkg-config ];
>
>   buildInputs = [ gtk2 ];
>
>   doInstallCheck = true;
>   nativeInstallCheckInputs = [ versionCheckHook ];
>
>   meta = {
>     description = "Dockapp for keeping small notes around on the desktop";
>     homepage = "https://sourceforge.net/projects/wmstickynotes/";
>     license = with lib.licenses; [ gpl3Only ];
>     maintainers = with lib.maintainers; [ pluiedev ];
>     platforms = lib.platforms.linux;
>     mainProgram = "wmstickynotes";
>   };})
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/357217#issuecomment-2499075132>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAFUFAEBJEXYA6FUTXELOI32COJFXAVCNFSM6AAAAABSBXLB7WVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDIOJZGA3TKMJTGI>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
