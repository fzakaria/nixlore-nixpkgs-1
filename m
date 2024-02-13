From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ft: add systemd hardening helpers
Date: Tue, 13 Feb 2024 15:37:41 +0000
Message-ID: <288418.c1941809927@nixpkgs.nixlore.dev>
In-Reply-To: <288418@nixpkgs.nixlore.dev>
References: <288418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288418#issuecomment-1941809927
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would lead to a rather unpleasant mix of serviceConfig overrides with some harden attributes set.

I do not get why that would be unpleasant. We cannot cover everything with just custom helpers without almost literally copying everything into `harden`. My exact goal there was to provide "sane defaults" with some basic escape hatches and at the same time if someone needs something more custom, then can (and should) use `serviceConfig` directly.

>  I think a better approach would be to have a harden option create a completely unpriviliged service by default with options (and presets) for the service to gain more priviliges.

That is pretty much how it works in current PR state.
