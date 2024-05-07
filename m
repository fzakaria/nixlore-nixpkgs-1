From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains.plugins: add AsciiDoc, StringManipulation, AceJump, Mermaid and AWS toolkit
Date: Tue, 07 May 2024 09:24:32 +0000
Message-ID: <285605.c2097847683@nixpkgs.nixlore.dev>
In-Reply-To: <285605@nixpkgs.nixlore.dev>
References: <285605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285605#issuecomment-2097847683
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@liff I tried to built this locally in order to verify this change. I have a local checkout of nixpkgs and cherry picked the commits from this PR to that checkout. I configured my IntelliJ package like so:

```
      (jetbrains.plugins.addPlugins jetbrains.idea-community ["string-manipulation" "acejump" "asciidoc" "aws-toolkit--amazon-q-codewhisperer-and-more" "mermaid"])
```

However when building my system I get

```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/8sgj1a2k7msya7l8vw59qvcl7ixddcc7-source.drv^*'

trying https://plugins.jetbrains.com/files/11349/524976/aws-toolkit-jetbrains-2.19-241.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:--  0:00:01 --:--:-->
curl: (35) Recv failure: Connection reset by peer
error: cannot download source from any mirror
```

It looks like aws toolkit was moved and the URL is returning 301 now:

```
❯ http HEAD https://plugins.jetbrains.com/files/11349/524976/aws-toolkit-jetbrains-2.19-241.zip
HTTP/1.1 301 Moved Permanently
Connection: keep-alive
Content-Length: 0
Date: Tue, 07 May 2024 09:23:47 GMT
Location: https://downloads.marketplace.jetbrains.com/files/11349/524976/aws-toolkit-jetbrains-2.19-241.zip
Via: 1.1 f47fcc9b2aa47ced36c40c318e6f006a.cloudfront.net (CloudFront)
X-Amz-Cf-Id: hqAL3h1h-QiyHNSeI-aSZVBiukGhvygbzz0E_SbGypQG2w7EyeGW7Q==
X-Amz-Cf-Pop: DUS51-P2
X-Cache: Miss from cloudfront
```

Any idea how to fix that?
