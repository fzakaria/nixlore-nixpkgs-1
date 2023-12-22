From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable automatic advertise of HTTP/3 protocol support
Date: Fri, 22 Dec 2023 21:25:00 +0000
Message-ID: <275484.r1795170795@nixpkgs.nixlore.dev>
In-Reply-To: <275484@nixpkgs.nixlore.dev>
References: <275484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275484#pullrequestreview-1795170795
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for clarifying the need for this change.

This seems to be the only use of `add_header`, so LGTM. Just some grammar/phrasing nits.

I'd love a follow-up PR that introduces an option like `services.nginx.virtualHosts.<name>.extraLocationConfig`, whose content is added to all `services.nginx.virtualHosts.<name>.locations.*.extraConfig`. Then the `add_header Alt-Svc 'h3=":$server_port"; ma=86400';` could safely be added there.
