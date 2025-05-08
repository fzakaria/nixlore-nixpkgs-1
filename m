From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnetFixupHook: fix runtimeDeps on darwin
Date: Thu, 08 May 2025 16:17:52 +0000
Message-ID: <405280.c2863612321@nixpkgs.nixlore.dev>
In-Reply-To: <405280@nixpkgs.nixlore.dev>
References: <405280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405280#issuecomment-2863612321
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That feels quite hacky though.

I sort of feel the opposite, like we shouldn't need portable shell scripts when we know what platform we're targeting.  To me it's like if we used `$OSTYPE` in a phase hook instead of doing `lib.optionalString stdenv.isDarwin "blah"`.

There aren't a tonne of examples, but there are some places that do (e.g.):

```
    wrapProgram $out/bin/${pname} \
      --set JAVA_HOME "${jre}" \
      --suffix ${
        if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"
      } : ${lib.makeLibraryPath buildInputs}
```

Once you have the branch in the shell script, any change to either side of the branch will require a full rebuild for both platforms.
