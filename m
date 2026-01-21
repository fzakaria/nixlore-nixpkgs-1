From: "stvhay" <stvhay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcbuild.xcrun: issues in fallback handling
Date: Wed, 21 Jan 2026 23:45:02 +0000
Message-ID: <376958.c3781666278@nixpkgs.nixlore.dev>
In-Reply-To: <376958@nixpkgs.nixlore.dev>
References: <376958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376958#issuecomment-3781666278
X-GitHub-Login: stvhay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone frustrated trying to deal with this and looking for a workaround I finally parsed the various bug reports and wanted to state it here clearly:

In flake.nix:

```
shellHook = ''
    if [[ "$(uname)" == "Darwin" ]]
    then
        # filter out xcrun from $PATH
        export PATH=$(echo "$PATH" | tr ':' '\n' | grep -v '/nix/store/.*xcbuild.*/bin' | tr '\n' ':' | sed 's/:$//')
        unset DEVELOPER_DIR
    fi
```

Hope this helps someone.
