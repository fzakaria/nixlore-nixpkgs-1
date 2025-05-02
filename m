From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-fonts: add with warning alias mplus for m+
Date: Fri, 02 May 2025 08:11:14 +0000
Message-ID: <403294.r2811421631@nixpkgs.nixlore.dev>
In-Reply-To: <403294@nixpkgs.nixlore.dev>
References: <403294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403294#pullrequestreview-2811421631
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

In general, I don't think we should make such an effort to support nerd fonts renamed. The fact upstream and Homebrew decided to rename the casks is very rare - something that I expect not to happen frequently enough that would require maintaining an `aliases.nix` file.

Also, we are at the verge of a NixOS release, and the big `nerd-fonts` separation PR (https://github.com/NixOS/nixpkgs/pull/354543) didn't even reach `release-24.11` - another reason why I don't think aliases are justified. (My standpoint indeed got lucky that the timings were as they were.)

Also note that evaluation (that is done with `config.allowAliases = false`) fails at the moment.

If in the future we'll encounter another rename, we can indeed start maintain an aliases file. We should be able to notice that by looking at the eval summary (the screenshot is from https://github.com/NixOS/nixpkgs/pull/401619):

![image](https://github.com/user-attachments/assets/aed4c50b-b6ca-4474-a4a1-46a547517205)

In the past we had ofborg putting PR labels for PRs that remove / add attributes, but I think this depends upon:

- https://github.com/NixOS/nixpkgs/issues/355847
