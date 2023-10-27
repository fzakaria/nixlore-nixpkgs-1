From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iproute2: use rt_tables.d to avoid IFD
Date: Fri, 27 Oct 2023 11:47:06 +0000
Message-ID: <263762.c1782777275@nixpkgs.nixlore.dev>
In-Reply-To: <263762@nixpkgs.nixlore.dev>
References: <263762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263762#issuecomment-1782777275
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Intuitively I'd say that this breaks old configurations that rely on `environment.etc."iproute2/rt_protos".text = "something"` for appending (as it was pointed out [#242453 (comment)](https://github.com/NixOS/nixpkgs/pull/242453#issuecomment-1774139790), thanks @NickCao) lines?
>
> These configurations are possibly assuming that this module would take care of having the default table names in there, which would be no longer the case.

But the merged PR <https://github.com/NixOS/nixpkgs/pull/262767> already breaks all configurations that rely on `environment.etc."iproute2/{bpf_pinning,ematch_map,group,nl_protos,rt_dsfield,rt_protos,rt_realms,rt_scopes}".text`. Now only `rt_tables` still have this kind of compatibility...

Maybe we can add this information to the release notes of `23.11`, as a backward incompatibility?

https://github.com/NixOS/nixpkgs/pull/263762/commits/f2616a93159d1542660e0cdc421c34a94e929acb

- `networking.iproute2.enable` now does not set `environment.etc."iproute2/{CONFIG_FILE_NAME}"`.

  Setting `environment.etc."iproute2/{CONFIG_FILE_NAME}".text` will override the whole configuration file instead of appending it to the upstream configuration file.

  `CONFIG_FILE_NAME` includes `bpf_pinning`, `ematch_map`, `group`, `nl_protos`, `rt_dsfield`, `rt_protos`, `rt_realms`, `rt_scopes`, and `rt_tables`.
