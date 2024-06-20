From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/acme: check consistent account hash for legacy settings as well
Date: Thu, 20 Jun 2024 15:25:03 +0000
Message-ID: <318818.c2180974908@nixpkgs.nixlore.dev>
In-Reply-To: <318818@nixpkgs.nixlore.dev>
References: <318818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318818#issuecomment-2180974908
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that's interesting. I was already expecting `wait_for_unit` to fail for the acme service due to being unable to reach the actual letsencrypt server from the sandbox, and actually depended on an exception being thrown in my first draft of the test. But somehow, that was not the case when running the test.

I've adjusted the test to permit an exception in this case, as `wait_for_unit` is used only to ensure execution order, not depend on service success.
