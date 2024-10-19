From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/suricata: Fix module and add to module-list
Date: Sat, 19 Oct 2024 18:21:45 +0000
Message-ID: <349826.rc1807441873@nixpkgs.nixlore.dev>
In-Reply-To: <349826.rc1807440434@nixpkgs.nixlore.dev>
References: <349826@nixpkgs.nixlore.dev> <349826.rc1807440434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349826#discussion_r1807441873
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -22,7 +22,10 @@ let
>      ;
>  in
>  {
> -  meta.maintainers = with lib.maintainers; [ felbinger ];
> +  meta = {
> +    maintainers = with lib.maintainers; [ felbinger ];
> +    buildDocsInSandbox = false;

I agree, seams like these two default values we're responsible. I adjusted it as you suggested, thanks!
