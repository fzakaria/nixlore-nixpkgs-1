From: "vaavaav" <vaavaav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autenticacao-gov-pt-bin: init at 13.3.3
Date: Sun, 15 Jun 2025 00:44:33 +0000
Message-ID: <414318.rc2147386633@nixpkgs.nixlore.dev>
In-Reply-To: <414318.rc2147377975@nixpkgs.nixlore.dev>
References: <414318@nixpkgs.nixlore.dev> <414318.rc2147377975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414318#discussion_r2147386633
X-GitHub-Login: vaavaav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix b/pkgs/by-name/au/autenticacao-gov-pt-bin/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +    xercesc_3_2
> +    xml-security-c
> +  ];
> +
> +  unpackPhase = ''
> +    ostree init --repo=pteid --mode=archive-z2
> +    ostree static-delta apply-offline --repo=pteid ${src}
> +    ostree checkout --repo=pteid -U $(echo pteid/objects/*/*.commit | sed -E "s/.*\/([^\/]+)\/([^\/]+)\.commit$/\1\2/") pteid_out

I usually prefer less steps, but this works too, so I will accept the suggestion.
