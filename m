From: "ilyist" <ilyist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moonlight: init at 1.3.9; discord: added option to inject moonlight client mod; maintainers: add ilys
Date: Tue, 04 Feb 2025 15:14:25 +0000
Message-ID: <378711.c2634276736@nixpkgs.nixlore.dev>
In-Reply-To: <378711@nixpkgs.nixlore.dev>
References: <378711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378711#issuecomment-2634276736
X-GitHub-Login: ilyist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DontEatOreo
```diff
lib.strings.optionalString withMoonlight ''
  mv $out/Applications/${desktopName}.app/Contents/Resources/app.asar $out/Applications/${desktopName}.app/Contents/Resources/_app.asar
  mkdir $out/Applications/${desktopName}.app/Contents/Resources/app.asar
  echo '{"name":"discord","main":"injector.js","private": true}' > $out/Applications/${desktopName}.app/Contents/Resources/app.asar/package.json
-   echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/Applications/${desktopName}.app/Contents/Resources/app.asar/index.js
+   echo 'require("${moonlight}/injector.js").inject(require("path").join(__dirname, "../_app.asar"));' > $out/Applications/${desktopName}.app/Contents/Resources/app.asar/injector.js
'';
```
