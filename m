From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Mon, 09 Sep 2024 23:22:26 +0000
Message-ID: <334557.c2339319626@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#issuecomment-2339319626
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can use ExecStopPost= or OnSuccess=, which would be the intended way to handle this for regular services, too.

This is *not* how you should think of it. The `Type` you should apply is not determined by how long-running the process is. It's determined by *what does it mean to be ordered `After=` this service?* There is absolutely nothing wrong with a long-running oneshot service, as long as it doesn't run indefinitely. If someone needs some logic to be performed after `renovate.service` is done, telling them to add directives like `ExecStopPost` or `OnSuccess` to `renovate.service` doesn't seem right to me. That's making changes to another module when we could just have meaningful ordering semantics like normal. It seems generally preferable to create separate units for separate things, and to have proper dependencies and ordering between them.

I vote no to this change.
