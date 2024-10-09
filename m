From: "quickdudley" <quickdudley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq outputs error everytime the graph content is edited
Date: Wed, 09 Oct 2024 20:52:15 +0000
Message-ID: <341683.c2403407410@nixpkgs.nixlore.dev>
In-Reply-To: <341683@nixpkgs.nixlore.dev>
References: <341683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341683#issuecomment-2403407410
X-GitHub-Login: quickdudley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stderr output from Logseq includes a few more details than the error box in the Logseq UI:

```
09:40:36.757 › Error: The module '/nix/store/6may7l5jlg3s3gaj7vy11rliq0q9zcbv-logseq-0.10.9/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 118. This version of Node.js requires
NODE_MODULE_VERSION 128. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: logseq_local_/home/jeremy/Documents/Logseq
09:40:36.759 › cannot unlink search db: Error: ENOENT: no such file or directory, unlink '/home/jeremy/.config/Logseq/search/logseq_local__home_jeremy_Documents_Logseq'
    at Object.unlinkSync (node:fs:1884:11) 
    at $electron$search$open_db_BANG_$$ (/nix/store/6may7l5jlg3s3gaj7vy11rliq0q9zcbv-logseq-0.10.9/share/logseq/resources/app/electron.js:14542:42)
    at $electron$search$get_or_open_db$$ (/nix/store/6may7l5jlg3s3gaj7vy11rliq0q9zcbv-logseq-0.10.9/share/logseq/resources/app/electron.js:14584:3)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/6may7l5jlg3s3gaj7vy11rliq0q9zcbv-logseq-0.10.9/share/logseq/resources/app/electron.js:14588:41)
    at /nix/store/6may7l5jlg3s3gaj7vy11rliq0q9zcbv-logseq-0.10.9/share/logseq/resources/app/electron.js:15533:62
```

So basically the `better_sqlite` module needs to run under the specific node version its native functions were compiled against, whereas the default electron package in nixpkgs brings in a different node version.

My gut feeling says this problem would be resolved by actually building Logseq in the derivation instead of unwrapping the AppImage, however when I tried to write a derivation to do that I got build errors I didn't know how to resolve (which has actually been the case every time I've tried to package anything that uses a node runtime)
