From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/systemd-stage-1: Support resolved
Date: Tue, 21 May 2024 06:45:21 +0000
Message-ID: <304322.c2121868044@nixpkgs.nixlore.dev>
In-Reply-To: <304322@nixpkgs.nixlore.dev>
References: <304322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304322#issuecomment-2121868044
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've added a test for `systemd-resolved`, but I'm not *quite* satisfied with it in stage 1. I couldn't do the `resolvectl query` part of the test in stage 1 for some reason. I get this:

```
example.com: resolve call failed: The name org.freedesktop.resolve1 was not provided by any .service files
```

And looking back at the logs, I sometimes see something like this,

```
client # [    1.333575] systemd[1]: systemd-networkd.service: Unexpected error response from GetNameOwner(): Connection terminated
client # [    1.341035] systemd[1]: systemd-resolved.service: Unexpected error response from GetNameOwner(): Connection terminated
```

Or sometimes something like this,

```
client # [    1.311828] systemd[1]: Failed to subscribe to NameOwnerChanged signal for 'org.freedesktop.network1': Transport endpoint is not connected
client # [    1.312865] systemd[1]: systemd-networkd.service: Cannot watch bus name org.freedesktop.network1: Transport endpoint is not connected
client # [    1.316867] systemd[1]: Failed to subscribe to NameOwnerChanged signal for 'org.freedesktop.resolve1': Transport endpoint is not connected
client # [    1.317882] systemd[1]: systemd-resolved.service: Cannot watch bus name org.freedesktop.resolve1: Transport endpoint is not connected
```

Or sometimes nothing indicative of any problems. No matter the logs, I get the `resolve call failed` error from `resolvectl`.
