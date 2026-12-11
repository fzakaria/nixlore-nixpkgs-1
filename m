From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Fri, 11 Dec 2026 18:33:40 +0000
Message-ID: <579760.rc4892137049@nixpkgs.nixlore.dev>
In-Reply-To: <579760.rc4803853360@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.rc4803853360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4892137049
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
> @@ -78,6 +78,83 @@ This can be achieved in two ways:
> [...]
>  
> +## Identity {#modular-service-identity}
> +
> +Modular services have `identity.*` options for running a service as a specific user or group.
> +The option values are *requests*: on platforms that support users, the service manager resolves them to the real values (the user name, its uid, and groups) when the values are read; on platforms without user support, they resolve to `null`.
> +
> +By default, each service gets its own user on platforms that support users.
> +The user's name is derived from the service's attribute path, and the uid/gid is allocated by the platform (e.g. NixOS picks a free uid at activation).

Probably a diagram solves this, not sure how to do a diagram in NixOS docs, not sure if there is a way, but I will look that up when I next touch this pr.
