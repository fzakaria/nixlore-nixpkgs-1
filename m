From: "kasbuunk" <kasbuunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: upgrade to version 1.24.2
Date: Wed, 09 Apr 2025 15:04:04 +0000
Message-ID: <397395.c2790046523@nixpkgs.nixlore.dev>
In-Reply-To: <397395@nixpkgs.nixlore.dev>
References: <397395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397395#issuecomment-2790046523
X-GitHub-Login: kasbuunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sha seems to be incorrect and a different length compared to the previous has. I computed it by downloading the archive locally and running:

```sh
 shasum -a 256 ~/Downloads/go1.24.2.src.tar.gz
9dc77ffadc16d837a1bf32d99c624cb4df0647cee7b119edd9e7b1bcc05f2e00  /Users/xxx/Downloads/go1.24.2.src.tar.gz
```

Then pasted the hash in the field. 

The significant part of the error seems to be:
```
error: invalid SRI hash '9dc77ffadc16d837a1bf32d99c624cb4df0647cee7b119edd9e7b1bcc05f2e00'
```

Edit: I had to encode from hex to base64:
```sh
$ echo -n 9dc77ffadc16d837a1bf32d99c624cb4df0647cee7b119edd9e7b1bcc05f2e00 | xxd -r -p | base64
ncd/+twW2DehvzLZnGJMtN8GR87nsRnt2eexvMBfLgA=
```
