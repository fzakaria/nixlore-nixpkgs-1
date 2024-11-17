From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: 0-unstable-2024-10-24 -> 0-unstable-2024-11-25
Date: Sun, 17 Nov 2024 22:19:43 +0000
Message-ID: <356391.c2481629537@nixpkgs.nixlore.dev>
In-Reply-To: <356391@nixpkgs.nixlore.dev>
References: <356391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356391#issuecomment-2481629537
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this out, but seems to break the CSS on subpages of my hydra instance:

![image](https://github.com/user-attachments/assets/80f8440b-fc8b-48ee-a864-ce0cf17fbcc6)

Javascript console in my browser
```
GET
http://localhost:3000/static/fontawesome/css/all.css
[HTTP/1.1 404 Not Found 27ms]

GET
http://localhost:3000/static/bootstrap/js/bootstrap.min.js
[HTTP/1.1 404 Not Found 31ms]

GET
http://localhost:3000/static/bootstrap/css/bootstrap.min.css
[HTTP/1.1 404 Not Found 27ms]

Layout was forced before the page was fully loaded. If stylesheets are not yet loaded this may cause a flash of unstyled content. [jquery-3.4.1.min.js:2:52150](http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js)
GET
http://localhost:3000/static/bootstrap/js/bootstrap.min.js
[HTTP/1.1 404 Not Found 15ms]

Loading failed for the <script> with source “http://localhost:3000/static/bootstrap/js/bootstrap.min.js”. [nixpkgs:19:101](http://localhost:3000/project/nixpkgs)
jQuery.Deferred exception: $.fn.popover is undefined @http://localhost:3000/static/js/common.js:53:5
e@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:29453
Deferred/then/l/</t<@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:29755
setTimeout handler*Deferred/then/l/<@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:29964
c@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:27742
fireWith@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:28487
fire@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:28523
c@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:27742
fireWith@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:28487
ready@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:31460
B@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:31239
EventListener.handleEvent*@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:31608
@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:220
@http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js:2:225
 undefined [jquery-3.4.1.min.js:2:31008](http://localhost:3000/static/js/jquery/jquery-3.4.1.min.js)
Uncaught TypeError: $.fn.popover is undefined
    <anonymous> http://localhost:3000/static/js/common.js:53
    jQuery 13
[common.js:53:5](http://localhost:3000/static/js/common.js)
GET
http://localhost:3000/favicon.ico
[HTTP/1.1 404 Not Found 0ms]
```
