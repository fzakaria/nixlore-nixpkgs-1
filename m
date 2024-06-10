From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Mon, 10 Jun 2024 18:15:04 +0000
Message-ID: <287611.rc1633658200@nixpkgs.nixlore.dev>
In-Reply-To: <287611.rc1623245479@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.rc1623245479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1633658200
X-GitHub-Login: dblsaiko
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

Ah, looks like all the man page files are all over the repo. That's annoying. I assumed they were all in the doc directory and then blanket replace in just that directory with the two paths would have been fine, but like this it would be pretty sketchy to do imo.

Yeah, then leave it as is for now. I opened an issue in their repo: https://github.com/heimdal/heimdal/issues/1244
