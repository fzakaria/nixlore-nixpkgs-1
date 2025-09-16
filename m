From: "hale" <hale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: 7.56.2 -> 7.70.2
Date: Tue, 16 Sep 2025 10:26:03 +0000
Message-ID: <418566.c3297517610@nixpkgs.nixlore.dev>
In-Reply-To: <418566@nixpkgs.nixlore.dev>
References: <418566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418566#issuecomment-3297517610
X-GitHub-Login: hale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built this locally and reproduced that error @ryand56 - was able to fix by adding the "kubelet" build tag to this list:

https://github.com/ryand56/nixpkgs/blob/da1857eb256b0f950f61a5f0a6a8458a58e94558/pkgs/tools/networking/dd-agent/datadog-agent.nix#L84

(The container tailer code requires kubelet interfaces that are only compiled when the kubelet build tag is present)
