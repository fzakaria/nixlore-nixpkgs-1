From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Increase default heap size to 3GB.
Date: Fri, 24 May 2024 01:56:15 +0000
Message-ID: <298034.c2128346806@nixpkgs.nixlore.dev>
In-Reply-To: <298034@nixpkgs.nixlore.dev>
References: <298034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298034#issuecomment-2128346806
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: SBCL from Nix can now have its memory controlled using an envvar:
```
$ sbcl --script <<<'(format T "~A~%" (sb-kernel::dynamic-space-size))'
1073741824
$ NIX_SBCL_DYNAMIC_SPACE_SIZE=3gb sbcl --script <<<'(format T "~A~%" (sb-kernel::dynamic-space-size))'
3221225472
```
