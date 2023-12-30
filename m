From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaults: init at 0.6.1
Date: Sat, 30 Dec 2023 22:09:38 +0000
Message-ID: <277746.rc1438730226@nixpkgs.nixlore.dev>
In-Reply-To: <277746.rc1438721300@nixpkgs.nixlore.dev>
References: <277746@nixpkgs.nixlore.dev> <277746.rc1438721300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277746#discussion_r1438730226
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaults/package.nix b/pkgs/by-name/va/vaults/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "GTK frontend for encrypted vaults supporting gocryptfs and CryFS for encryption.";
> +    homepage = "https://mpobaschnig.github.io/vaults/";
> +    changelog = "https://github.com/mpobaschnig/vaults/releases/tag/${version}";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ benneti ];
> +    meta.mainProgram = pname;

Parameterizing `pname` is not a good idea. The explanation is a bit convoluted, but, summarizing, one of the reasons is that argument overriding is harder in presence of too much attributes being bound like this.
