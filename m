From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: updateScript: use upstream declarations and website generation scripts rather than parsing the website
Date: Tue, 17 Dec 2024 13:18:59 +0000
Message-ID: <365900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365900
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, the kernel updates script parses the kernel.org website to figure out which releases are supported and which is the newest version for each.
 
I had a look at how that website is generated and it appears it's [this script](https://git.kernel.org/pub/scm/docs/kernel/website.git/tree/plugins/releases.py?id=e6083565a79c3d711c1a76d9312b8c00e06b826b) which uses [this python config file](https://git.kernel.org/pub/scm/docs/kernel/website.git/tree/pelicanconf.py?id=e6083565a79c3d711c1a76d9312b8c00e06b826b) as its ground truth.

The upstream script looks well engineered at a glance and likely could be used for our purposes without requiring any upstream changes but I didn't look too closely.

The current script seems to be working just fine, so there isn't any urgent need to change it but IMHO this would make for a much better API than parsing the HTML which this script generates and it's python on both ends too.

cc @K900 @alyssais @TredwellGit @Ma27 @NeQuissimus

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365900
