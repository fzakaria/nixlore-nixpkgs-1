From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Thu, 04 Jul 2024 07:50:46 +0000
Message-ID: <313671.c2208335299@nixpkgs.nixlore.dev>
In-Reply-To: <313671@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#issuecomment-2208335299
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests would be a great idea. Some example config on a host that shows hitting it with the [EICAR test string](https://en.wikipedia.org/wiki/EICAR_test_file), if there's a rule for that, would be awesome.
> 
> EDIT: if we do this, it's also a good idea to make sure the verbatim EICAR test string doesn't end up in nixpkgs, so we don't trigger false positives in virus scanners forever. Something like `$(echo ... | base64 -w0 | rev)` should be sufficient.

> Recommendation from OPNSense that may be good: https://forum.opnsense.org/index.php?PHPSESSID=579lknpd8pikna84ehfodi1c12&topic=31461.msg151830#msg151830

The only rule I found so far for eicar in my sources is:
```
alert http $EXTERNAL_NET any -> $HOME_NET any (msg:"ET MALWARE EICAR File Sent With X-Powered By Kaspersky Labs 2022-11-03"; flow:established,to_client; http.stat_code; content:"200"; http.response_header; header_lowercase; content:"x-powered-by|3a 20|Kaspersky|20|Labs"; startswith; http.response_header; content:"|0d 0a|content-disposition|3a 20|attachment|3b 20|filename|3d 22|eicar|2e|zip|22|"; distance:0; fast_pattern; http.header_names; to_lowercase; content:"|0d 0a|server|0d 0a|"; file.data; content:"PK"; within:2; classtype:trojan-activity; sid:2039680; rev:2; metadata:affected_product Windows_XP_Vista_7_8_10_Server_32_64_Bit, attack_target Client_Endpoint, created_at 2022_11_03, deployment Perimeter, signature_severity Informational, updated_at 2024_04_26;)
```

I think putting this in a test would be kinda hard, so I guess creating a simpler rule would be easier. But I think the rule needs to contain the string itself too, so to be honest, I don't see where this is a good test. It's just like the "Output of `id`" test comparing the network traffic with a predefined expression. I don't want to test suricata itself, just the module. Maybe you can elaborate on why you think it's useful.
