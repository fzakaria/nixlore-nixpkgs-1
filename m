From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprland: 44.0 -> 44.1
Date: Thu, 10 Oct 2024 07:22:34 +0000
Message-ID: <347624.c2404265100@nixpkgs.nixlore.dev>
In-Reply-To: <347624@nixpkgs.nixlore.dev>
References: <347624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347624#issuecomment-2404265100
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did you merge this PR then? 

As a distro, we can't just go around breaking packages if we can avoid it. Looking at the plugins mentioned, it appears all we would have had to do to avoid all such breakaged was wait a short while (~days) for compat to be restored.

I'm going to revert this. Let's hope it gets in the same eval.

***

Unstable does not mean we should just break things willy-nilly, it only means that *necessary* breaking changes aren't coordinated to happen at the same time and can happen at any time.

While there certainly can be the expectation of temporary breakages when avoiding them is unreasonable effort (i.e. core package updates where it is not reasonable for the PR author to find and fix all breakages), this does not extend to cases where it's trivial to avoid the breakage.

Unless something is explicitly time-critical such as i.e. security, getting stuff updated is by no means time-critical; we can always wait a few days or even weeks if we have to. (Though that would be rather extreme.)  
As a distro it's even well "within our rights" to hold back a package update if we think the upstream release needs to be cooked a little longer (i.e. mesa where we never ship .0).
