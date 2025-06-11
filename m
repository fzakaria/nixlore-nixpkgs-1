From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Wed, 11 Jun 2025 11:13:09 +0000
Message-ID: <383225.c2962276815@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-2962276815
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have any special configuration, just a VM running this service, nothing more. Once I make the changes, the services will not start.

I'm not sure how to reproduce this then, because if I start a new VM I get:

```
System.UnauthorizedAccessException: Access to the path '/var/lib/technitium-dns-server/blocklists' is denied.
```

Could you share the output of `systemctl cat technitium-dns-server.service` when it's working, and look for logs when it's failing?  Maybe also a detailed directory listing showing `/var/lib/technitium-dns-server`?
