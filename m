From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: realmd
Date: Wed, 10 Apr 2024 15:38:26 +0000
Message-ID: <303144.c2047883090@nixpkgs.nixlore.dev>
In-Reply-To: <303144@nixpkgs.nixlore.dev>
References: <303144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303144#issuecomment-2047883090
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now working on Samba module to prepare the work for the Samba AD DC integration:

* https://github.com/NixOS/nixpkgs/pull/302645
* https://github.com/NixOS/nixpkgs/pull/302681

I would like to use a Samba AD DC environment for the realmd NixOS test.

Nodes for the realmd NixOS test:
* 1 Samba AD DC node
  * Needs a Samba AD DC module (services.samba.ad-dc with enable and ensureDomain attributes)
  * The module will run `samba-tool domain provision` automatically to bootstrap the Active Directory domain
* 1 realmd client node which joins the domain controller and test that an AD user can connect on the node.
