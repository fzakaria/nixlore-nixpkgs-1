From: "axelsimon" <axelsimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: useACMEHost support for kanidm service module
Date: Wed, 26 Mar 2025 23:28:50 +0000
Message-ID: <326206.c2755994332@nixpkgs.nixlore.dev>
In-Reply-To: <326206@nixpkgs.nixlore.dev>
References: <326206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326206#issuecomment-2755994332
X-GitHub-Login: axelsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think i have just hit this issue with a kanidm install failing on NixOS 24.11 with the following in the `kanidm.service` logs:
```
kanidm.service: Failed to set up mount namespacing: /var/lib/acme/idm.example.com: No such file or directory
kanidm.service: Failed at step NAMESPACE spawning /nix/store/wzzclv4ijh04nqy3l7mpjl9nr52aahlc-kanidm-1.4.6/bin/kanidmd: No such file or directory
```
The directory and relevant certificate and key files are properly created by `security.acme.certs.<idm.example.com>`, just to be clear.

@erictapen @Flakebi can we trouble you to have a look?
