From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glsl_analyzer: init at 1.4.5
Date: Sat, 27 Apr 2024 12:29:51 +0000
Message-ID: <295076.c2080542198@nixpkgs.nixlore.dev>
In-Reply-To: <295076@nixpkgs.nixlore.dev>
References: <295076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295076#issuecomment-2080542198
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we add something like

```
postPatch = ''
  substituteInPlace build.zig \
    --replace-fail 'b.run(&.{ "git", "describe", "--tags", "--always" })' '"${src.rev}"'
'';
```

To replace https://github.com/nolanderc/glsl_analyzer/blob/da890897ef5c4b1e6328cd614ed1808f00a0d351/build.zig#L100
