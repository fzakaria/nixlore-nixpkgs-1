From: "hmemcpy" <hmemcpy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: Add libGL as a LD library for JetBrains IDEs
Date: Tue, 08 Apr 2025 13:02:43 +0000
Message-ID: <397059.c2786368290@nixpkgs.nixlore.dev>
In-Reply-To: <397059@nixpkgs.nixlore.dev>
References: <397059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397059#issuecomment-2786368290
X-GitHub-Login: hmemcpy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtomvan Hello again!
I adjusted the `mkJetBrainsProduct` to always append `[ libGL ]` for Linux to the `extraLdPath`. I tested it locally by trying it with Webstorm: the existing package has the same problem with missing libGL. After my change, I built `jetbrains.webstorm` locally - and the problem was resolved! :) so this indeed fixes it for all IDEs!
