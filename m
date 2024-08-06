From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pretix gives "Unknown Host" error
Date: Tue, 06 Aug 2024 18:05:11 +0000
Message-ID: <332779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332779
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the pretix module, we're getting an "Unknown Host" page. All requests get logged as "bad request". I found [this issue](https://github.com/pretix/pretix/discussions/2601#discussioncomment-2624107), and the first comment under it pointed to the Host header nginx is sending to pretix.

Adding the following fixes the problem, but I don't know enough about pretix or nginx to say whether this should be added to the pretix module, or if it's something specific to our setup.

```
services.nginx.virtualHosts.${services.pretix.nginx.domain} = {
  locations."/".extraConfig = ''
    proxy_set_header Host $host;
  '';
};
```

The configuration is private. I can make a minimal reproduction of the problem if that's helpful, but I figured before I put in that effort the maintainer might understand what's going on just from this much.

### notify maintianers
@mweinelt 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332779
