From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sat, 08 Jun 2024 21:31:58 +0000
Message-ID: <287611.rc1632112667@nixpkgs.nixlore.dev>
In-Reply-To: <287611.rc1623245479@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.rc1623245479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1632112667
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/kerberos-server.md b/nixos/modules/services/system/kerberos/kerberos-server.md
> @@ -0,0 +1,55 @@
> [...]
> +    };
> +  };
> +}
> +```
> +
> +## Notes {#module-services-kerberos-server-notes}
> +
> +- The Heimdal documentation will sometimes assume that state is stored in `/var/heimdal`, but this module uses `/var/lib/heimdal` instead.

I think this could be more effort than reward. While I like the idea of having the manpages corrected to satisfy the distro's quirks, the rest of the docs assumes a lot of other stuff that is not true for NixOS as well that is nontrivial to change and maintain. I think most users will already read the docs with a grain of salt.

Do you propose patching the path with a repo-wide find and replace?
