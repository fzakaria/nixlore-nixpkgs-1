From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: kaldi: fix build
Date: Fri, 23 May 2025 19:30:34 +0000
Message-ID: <410200.c2905585530@nixpkgs.nixlore.dev>
In-Reply-To: <410200@nixpkgs.nixlore.dev>
References: <410200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410200#issuecomment-2905585530
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The best way here is to correct these errors, submit patch upstream, or extract patches from existing commits.

I completely agree with you. Unfortunately, it seems to me that the version [used by Kaldi](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/by-name/ka/kaldi/package.nix#L67), is [no longer being properly maintained](https://github.com/kkm000/openfst/issues/58).

Perhaps we can patch this temporarily for the Nix package (though I don't fully understand how this works with the update scripts in the Nix code).

Basically, I feel that Kaldi is no longer being actively maintained; most people are now using the [next-generation kaldi](https://github.com/k2-fsa) (Icefall, K2, Sherpa, and Lhotse) and Kaldi is just being kept alive on the side.


> > Looks like this is related to #370750
> 
> The PR is adding the check, aiming to let you know there are broken symlinks. Instead of figuring out why there are dangling symlinks, you disabled the check. Why?

I believe this is because we are only using files from the experiments folder (`egs`). It is common practice to copy files from this folder to your own experiment folder.

When using something like

```diff
   postInstall = ''
     mkdir -p $out/share/kaldi
-    cp -r ../egs $out/share/kaldi
+    cp -r --dereference ../egs $out/share/kaldi
   '';
```

There are no broken symlinks, but the folder size increases significantly.

```bash
# with --dereference
$ du -sh result/share/kaldi/egs
1.1G    result/share/kaldi/egs

# Using `dontCheckForBrokenSymlinks = true;` to ignore broken symlinks
$ du -sh result/share/kaldi/egs
49M     result/share/kaldi/egs
```
