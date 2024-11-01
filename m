From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/release-notes: initial cleanup for 24.11
Date: Fri, 01 Nov 2024 17:34:12 +0000
Message-ID: <346059.rc1826108063@nixpkgs.nixlore.dev>
In-Reply-To: <346059.rc1810439787@nixpkgs.nixlore.dev>
References: <346059@nixpkgs.nixlore.dev> <346059.rc1810439787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346059#discussion_r1826108063
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
> @@ -138,63 +135,59 @@
> [...]
> -- [obs-studio](https://obsproject.com/), Free and open source software for video recording and live streaming. Available as [programs.obs-studio.enable](#opt-programs.obs-studio.enable).
> +- [obs-studio](https://obsproject.com/), a free and open source software for video recording and live streaming. Available as [programs.obs-studio](#opt-programs.obs-studio.enable).
>  
> -- [Veilid](https://veilid.com), a headless server that enables privacy-focused data sharing and messaging on a peer-to-peer network. Available as [services.veilid](#opt-services.veilid.enable).
> +- [Veilid](https://veilid.com), a privacy-focused, headless server for data sharing and messaging on a peer-to-peer network. Available as [services.veilid](#opt-services.veilid.enable).
>  
> -- [Fedimint](https://github.com/fedimint/fedimint), a module based system for building federated applications (Federated E-Cash Mint). Available as [services.fedimintd](#opt-services.fedimintd).
> +- [Fedimint](https://github.com/fedimint/fedimint), a module based system for building federated applications (Federated E-Cash Mint). Available as [services.fedimintd](#opt-services.fedimintd.enable).

> Having or not having .enable

As long as the `.enable` option exists, yes. As it turns out, fedimintd just [doesn't have one](https://github.com/NixOS/nixpkgs/blob/729d9ddec137ab399cfdab567072896de8a0ccf8/nixos/modules/services/networking/fedimintd.nix#L183-L187)

> IIRC the hyperlinks for module options are auto-filled by nixos-render-docs

As in `[](#opt-services.foo.enable)`? That does work, but it would end up making the hyperlink the literal `services.foo.enable` rather than only `services.foo` -- and most modules won't have a single root `services.foo` option
