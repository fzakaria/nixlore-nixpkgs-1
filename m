From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: remove bundled libpng
Date: Tue, 21 May 2024 14:37:56 +0000
Message-ID: <313250.r2068835343@nixpkgs.nixlore.dev>
In-Reply-To: <313250@nixpkgs.nixlore.dev>
References: <313250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313250#pullrequestreview-2068835343
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

👍 change LGTM
👍 commit LGTM
✔️ `vmware-view` seems to work no worse¹ than without this change
:white_check_mark: fixes #251148
:shrug: (I didn't test `vmware-usbarbitrator`)

:shipit: Ship it!

---
¹some issues I observed _regardless_ of this change (i.e., they happen the same with and without this change):
- When connecting from within my employer's network to my employer's VDI, a native login dialog rather than a browser window is used. Text typed into the username and password fields isn't always visible and if so, the login button looks like it continues to be disabled, but works anyway.
- After shutting down a remote session, closing the window listing possible servers to connect to leads to the program exiting with the following terminal output:
   ```
   viewusb.xml:1: parser error : Extra content at the end of the document
   " name="max-concurrent-connections">0</stat></add-client-info></client-info-usb>
                                                                                  ^
   /nix/store/vh3p18frm16q6y5zqcrf28mpwq2xcbd1-vmware-horizon-files-2312.1/bin/vmware-view: line 86: 70205 Segmentation fault      (core dumped) "$binPath/bin/$binFile" "$@"
   
   ```
   and exit code `139`.

Reviewed-by: das-g <das-g@users.noreply.github.com>
