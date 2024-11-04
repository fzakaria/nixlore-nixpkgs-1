From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github/PULL_REQUEST_TEMPLATE: re-think PR testing
Date: Mon, 04 Nov 2024 04:56:05 +0000
Message-ID: <353578.patch.f5d5970e4f3d@nixpkgs.nixlore.dev>
In-Reply-To: <353578@nixpkgs.nixlore.dev>
References: <353578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353578/commits/f5d5970e4f3d6b760a48b26d13a5d0953eb557df
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous template was quite rigid, vague and not used very often.

What we committers actually need is confidence that the PR works as intended and
doesn't break anything unexpectedly. Let's instead motivate PR authors aswell as
users of the component(s) to give us that confidence.

This hinges on a few assumptions:

- The author has usually already done some testing of their changes
- Most users affected by the change don't know about the PR
- Users of the component(s) who see the PR but aren't familiar with the
  contribution process don't feel empowered to help review the changes
- Reviewers find it hard to review components they're not familiar with
- People don't know how much just talking a little about the changes helps us
  committers judge their worthiness

Let's instead write the template in a way that motivates the:

- author to report on their testing; "selling" their PR to us
- author and users to tell us how to easily test the PR
- users to come and test the PR; becoming reviewers

Let's also do away with rigid forms. Reviewers need to interpret and read a
bunch of things as part of reviewing PRs anyways and this promotes human
communication, so simply let people write freeform messages.
---
 .github/PULL_REQUEST_TEMPLATE.md | 64 ++++++++++++++++++++++++++------
 1 file changed, 53 insertions(+), 11 deletions(-)

diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
index 16481ee4c513..48d23a043ec5 100644
--- a/.github/PULL_REQUEST_TEMPLATE.md
+++ b/.github/PULL_REQUEST_TEMPLATE.md
@@ -1,14 +1,63 @@
 
 <!--
-^ Please summarise the changes you have done and explain why they are necessary here ^
+^ Please summarise the changes you have done and explain why they are necessary above ^
 
-For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover breaking updates.
-For new packages please briefly describe the package or provide a link to its homepage.
+For package updates, please link to a changelog or describe the upstream changes yourself. This helps your fellow maintainers discover breaking changes which they need to look out for.
+For new packages, please briefly describe what the package is and why it should be added to Nixpkgs (i.e. because it's a popular, new, handy tool). Ideally also provide a link to its homepage.
+
+The following sections are entirely *optional* but most of the information that it asks you to provide will have to be enquired in any case (https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#the-committers-perspective). Filling this out at least a little bit goes a long way towards speeding up the review process, so please try to write as much as you think is reasonable.
+-->
+
+## What was tested
+
+<!--
+Us Nixpkgs maintainers need confidence that your change is good and doesn't break anything unexpectedly. If you have done testing on your changes to verify that they work as intended, please tell us about it. This helps us gain confidence in the quality of your PR which greatly helps to speed up the review process.
+
+I.e. that you have executed the [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests).
+
+Or, for functions and "core" functionality, the tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
+
+Also make sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages so that automated tools can find, execute and report them.
+
+(You don't need to write prose, bullet points are sufficient.)
+-->
+
+- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
+- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
+- [x] I have not tested these changes <!-- Please describe your testing! -->
+
+<!--
+Invite other users of the component(s) you changed to review your PR by [@-mentioning](https://github.blog/news-insights/mention-somebody-they-re-notified/) them or requesting a review if they're part of the NixOS Github organisation.
+When other users of the component test your PR and find it to work as expected, it greatly helps reviewers to gain confidence in the quality of your changes.
 -->
 
+
+
+If you actively use the component(s) changed in this PR, please test the component(s) built from this PR and report your findings. It really helps a lot.
+
+## How can reviewers test this PR?
+
+<!--
+In order for your PR to be merged, it must be reviewed by someone else. To increase the number of people who are able to review your PR, please provide simple and easy to execute steps that reviewers can follow to convince themselves that your changes work as intended. These should be easy to execute and should not require any significant setup process that a potential reviewer would have to work out themselves or domain knowlegde of the component on their part. Someone totally unfamiliar with the component(s) should be able to follow the steps in at maximum a few minutes without needing to do any research.
+
+Ideally, you should provide detailed reproduction steps as if you were reporting a bug; see it as reporting a feature ;)
+
+See also [the contributor's guide](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-help-committers-assess-your-pr).
+
+Examples:
+
+- "Run the `hello` binary and check whether it greets the world in the terminal output."
+- "Open the desktop application, open an image file in it via the `File` menu and apply the xyz filter to it. It should look all xyz'd up and not crash anymore."
+- "`nixos-rebuild build-vm` using the following NixOS config (...) and then open localhost:1234 in a browser. You should see a fancy dashboard and no red warning messages."
+-->
+
+
+
+If you are a user and have a simple setup for the component(s) changed by this PR which others could use to test this PR, please reply and share it with us.
+
 ## Things done
 
-<!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers. -->
+<!-- Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers that is easy to consume at a glance. -->
 
 - Built on platform(s)
   - [ ] x86_64-linux
@@ -18,13 +67,6 @@ For new packages please briefly describe the package or provide a link to its ho
 - For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
   - [ ] `sandbox = relaxed`
   - [ ] `sandbox = true`
-- [ ] Tested, as applicable:
-  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
-  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
-  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
-  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
-- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
-- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
 - [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
   - [ ] (Package updates) Added a release notes entry if the change is major or breaking
   - [ ] (Module updates) Added a release notes entry if the change is significant
