From: "gcleroux" <gcleroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: 1.3.11 -> 1.4.0
Date: Thu, 11 Jul 2024 19:43:09 +0000
Message-ID: <326347.c2223741879@nixpkgs.nixlore.dev>
In-Reply-To: <326347@nixpkgs.nixlore.dev>
References: <326347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326347#issuecomment-2223741879
X-GitHub-Login: gcleroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We _could_ also try to patch out the new prompt which offers auto-updates; but given that it is a one time thing (after declining), this doesn't seem too important.

Yeah, frankly I didn't give it much thought. I looked at the appimage and we could patch the autoUpdate with this:
```nix
    # Workaround for https://github.com/Dygmalab/Bazecor/issues/370
    postExtract = ''
      substituteInPlace \
        $out/usr/lib/bazecor/resources/app/.webpack/main/index.js \
        --replace-fail \
          'checkUdev=()=>{try{if(c.default.existsSync(f))return c.default.readFileSync(f,"utf-8").trim()===d.trim()}catch(e){u.default.error(e)}return!1}' \
          'checkUdev=()=>{return 1}'

      # Remove the Bazecor autoUpdate message
      substituteInPlace \
        $out/usr/lib/bazecor/resources/app/.webpack/main/index.js \
        --replace-fail \
          'if(void 0===o.get("settings.autoUpdate")){let t;"darwin"!==process.platform?(t={type:"question",buttons:["Decline","Consent"],cancelId:0,defaultId:1,title:"Bazecor auto update tool",message:"Bazecor will update automatically whenever possible",detail:"Do you want to make Bazecor able to auto update automatically?, click consent to authorize automatic downloads of new versions, if you decline this feature, you can enable it again in preferences."},s.dialog.showMessageBox(e,t).then((e=>{1===e.response?o.set("settings.autoUpdate",!0):o.set("settings.autoUpdate",!1)}))):(t={type:"question",buttons:["Consent","Decline"],cancelId:1,defaultId:0,title:"Bazecor auto update tool",message:"Bazecor will update automatically whenever possible",detail:"Do you want to make Bazecor able to auto update automatically?, click consent to authorize automatic downloads of new versions, if you decline this feature, you can enable it again in preferences."},s.dialog.showMessageBox(e,t).then((e=>{0===e.response?o.set("settings.autoUpdate",!0):o.set("settings.autoUpdate",!1)})))}' \
          'o.set("settings.autoUpdate", !1);'
    '';
```
It replaces the popup's code and disables the `autoUpdate` settings in the store instead.

I could commit this change, but I'm not sure if this will become more of an headache than anything down the line since patching the appimage is definitely a little jank.

Up to you really, I'm ok with either options.
