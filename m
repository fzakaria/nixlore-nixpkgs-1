From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bosh-cli: reference casual openssh
Date: Sun, 06 Jul 2025 21:00:44 +0000
Message-ID: <423021.c3042592110@nixpkgs.nixlore.dev>
In-Reply-To: <423021@nixpkgs.nixlore.dev>
References: <423021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423021#issuecomment-3042592110
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > so many unnecessary dependencies are pulled (e.g. libfido2 and the like)
> 
> Why unnecessary?

long story short: we need to judge for inclusion of tools which we reference in our image / SBOM and do not need. BOSH cli just communicates with an oauth server called UAA and the bosh director. Once authenticated with the bosh director ("server"), it just receives a credential set for VM login. It is a tool which is running on a server, not on a client. E.g. libfido is used for desktop installations
