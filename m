From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.acme is very flaky
Date: Sun, 19 Jan 2025 23:49:44 +0000
Message-ID: <374792.c2601075090@nixpkgs.nixlore.dev>
In-Reply-To: <374792@nixpkgs.nixlore.dev>
References: <374792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374792#issuecomment-2601075090
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current plan to tackle this:

- Review history and ongoing build failures for patterns (it tends to be something different each time)
- Investigate the dependency chains in acme systemd components for potential race conditions during activation
  - One thing I only recently learned about config activation is that systemd jobs start one service at a time rather than a bunch together. This challenges some assumptions I had about service startup ordering. I need to review each service used in an acme renewal to ensure it depends on the right services in the right order.
- Restructure the test suite by breaking it into many smaller integration tests for particular feature sets
- Get https://github.com/NixOS/nixpkgs/pull/355087 merged to reduce the number of services and thus the dependency chain
- Consider adding a target unit for correct ordering of the web server required for HTTP-01 renewal. There are some vague assumptions made currently and this could be causing issues.

I'm open to any other suggestions too. If anyone is eager to help, the first and second tasks would be great to get eyes on.

cc @NixOS/acme
