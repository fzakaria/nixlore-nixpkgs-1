From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: disable test_circular_imports test
Date: Mon, 30 Sep 2024 18:30:01 +0000
Message-ID: <340324.c2383892780@nixpkgs.nixlore.dev>
In-Reply-To: <340324@nixpkgs.nixlore.dev>
References: <340324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340324#issuecomment-2383892780
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yep I was ignoring them up until `ipykernel` started depending on debugpy (which pushed the review to over 1000 linux rebuilds). After that, I started merging a few updates through staging, but then decided to look through if debugpy was really necessary in those dependents.

Turns out it wasn't necessary in `ipykernel`: https://github.com/NixOS/nixpkgs/pull/339807, and was only used in `test_circular_imports` here, which imported a few components (including the debugpy component). Since each individual build of those components should already import those modules in their respective tests, I thought it made sense to disable `test_circular_imports`.
