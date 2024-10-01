From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Tue, 01 Oct 2024 17:37:32 +0000
Message-ID: <330595.c2386587997@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2386587997
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One aspect to consider with a future rewrite is tree sharding: Generating big files like we currently do makes the git repo size grow faster than it has to.
> By splitting up the generated code into smaller chunks we can avoid that.

This is not true, the actual problem is the amount of data stored.  
It doesn't matter whether you store i.e. 2MiB in 1 file or split into 1000 files, it's still 2MiB worth of information. (It's actually slightly worse the more files you have as each file has a fixed cost.)

What you really want to keep down w.r.t. repository size is therefore the amount of information you record, particularly hashes as they do not compress. I don't know the details but the current `recipes-archive-melpa.json` appears to record git rev hash + content hash for two versions for each package (normal(?) + unstable) which seems unnecessary; the version not used by default for emacsPackages should be relegated to the emacs-overlay. This would already cut your space usage by half to about 90Bytes per package which is reasonable IMHO.

It should also be noted that git is *extremely* good at storing large text files with minimal differences between them efficiently. The only things you should consider w.r.t. individual lockfile size would be the all the other tools used to interact with the files such as [your editor of choice](https://www.gnu.org/software/emacs/) or the GitHub UI. Though personally, I think trying to make visualisation tools able to handle data that ranges into megabytes *well* is a lost cause and e.g. sharding them just isn't worth the effort.
