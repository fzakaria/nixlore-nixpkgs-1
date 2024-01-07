From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: fix build with libxml2 2.12
Date: Sun, 07 Jan 2024 21:27:20 +0000
Message-ID: <279418.c1880179240@nixpkgs.nixlore.dev>
In-Reply-To: <279418@nixpkgs.nixlore.dev>
References: <279418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279418#issuecomment-1880179240
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picking this onto `staging-next` and replacing `stdenv` with `clangStdenv`, I get the following failure:

```
/build/source/mapshape.c:1755:3: error: call to undeclared function 'strlcpy'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  strlcpy(shpfile->source, filename, sizeof(shpfile->source));
  ^
/build/source/mapshape.c:1841:3: error: call to undeclared function 'strlcat'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  strlcat(dbfFilename, ".dbf", bufferSize);
  ^
/build/source/mapshape.c:1978:3: error: call to undeclared function 'strlcpy'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  strlcpy(tiFileAbsDir, tiFileAbsDirTmp, MS_MAXPATHLEN);
  ^
```
