From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `nixVersions.{git,nix_2_25_meson}`: init
Date: Thu, 02 Jan 2025 21:17:20 +0000
Message-ID: <359030.c2568389120@nixpkgs.nixlore.dev>
In-Reply-To: <359030@nixpkgs.nixlore.dev>
References: <359030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359030#issuecomment-2568389120
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to decide two main questions:
- do we want store paths per component?
  - (+) enables deployments where the target host does not have a Nix evaluator. This is a marginal improvement for security, and a significant improvement for compliance with certain government-mandated security standards.
  - (+) C API libraries can be omitted from a typical NixOS install (at least for now)
  - (+) CLI code can be omitted from apps that use the C API
  - (-) a couple extra narinfo and nar queries
  - otherwise https://github.com/NixOS/nixpkgs/pull/370305 can get the job done
- how do we keep the expressions in sync?
  - this comes with a script that copies from nix to nixpkgs
    - requires copies of the files for each release. Do we consider that bloat, or worth the ease of updates?
  - perhaps it should go the other way around. Could be done in follow-up
    - version conditionals are a bit weird to have in the nix repo, but harmless - also fairly easy to strip them out
