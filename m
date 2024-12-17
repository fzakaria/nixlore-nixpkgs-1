From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-component-tests: Remove top level attribute
Date: Tue, 17 Dec 2024 00:39:33 +0000
Message-ID: <364068.c2547256673@nixpkgs.nixlore.dev>
In-Reply-To: <364068@nixpkgs.nixlore.dev>
References: <364068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364068#issuecomment-2547256673
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if home-assistant-component-tests is removed you can still access individual tests through home-assistant.tests.components.

They wouldn't get run by hydra that way, which provides a helpful good/bad start point for bisects.

> That isn't the only option though. It's possible to have granularity without exposing it to the rest of the world. Afaik CI rebuild counts only include things exposed as their own attrs.

That way they aren't run by nixpkgs-review, the de facto standard review tool right now. A proposal to run passthru tests is stuck: https://github.com/Mic92/nixpkgs-review/pull/397.
