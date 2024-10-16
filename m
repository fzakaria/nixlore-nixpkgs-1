From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Wed, 16 Oct 2024 19:37:02 +0000
Message-ID: <342140.c2417777033@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2417777033
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@auroraanna In `secretsFile` just write `enterprise_pw=mypasswordhere`, as is, no escaping of any kind.
In `configuration.nix` you need something like this for WPA-EAP:
```nix
networking.wireless.networks."enterprise".auth = ''
  key_mgmt=WPA-EAP
  eap=PEAP
  identity="myuser@example.com"
  password=ext:enterprise_pw
'';
```
> I can't find anything on how wpa_supplicant's external secrets work.

As usual with hostapd/wpa_supplicant, there's not much to find. The `ext:` syntax is mentioned briefly in the example wpa_supplicant.conf file (linked in the manual page `wpa_supplicant(5)`). Some more context is found in this [commit message](https://w1.fi/cgit/hostap/commit/?id=e680a51e94a33591f61edb210926bcb71217a21a).

If you tell me what wasn't clear I can try to improve the NixOS release notes and the description of `secretsFile`.
