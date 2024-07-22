From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/suricata: init module
Date: Mon, 22 Jul 2024 10:41:10 +0000
Message-ID: <313671.rc1686345816@nixpkgs.nixlore.dev>
In-Reply-To: <313671.rc1658317743@nixpkgs.nixlore.dev>
References: <313671@nixpkgs.nixlore.dev> <313671.rc1658317743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313671#discussion_r1686345816
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/suricata/default.nix b/nixos/modules/services/networking/suricata/default.nix
> @@ -0,0 +1,218 @@
> [...]
> +        List of sources that should be enabled.
> +        Currently sources which require a secret-code are not supported.
> +      '';
> +    };
> +
> +    disabledRules = mkOption {
> +      type = types.listOf types.str;
> +      # protocol dnp3 seams to be disabled, which causes the signature evaluation to fail, so we disable the

So far I have not been able to find anything about this. Regardless of the suricata configuration when I remove these rules from the disabledRules option I get the following error:

<pre>
Jul 22 10:33:55 nixos suricata[23721]: i: suricata: This is Suricata version 7.0.5 RELEASE running in SYSTEM mode
Jul 22 10:33:55 nixos suricata[23721]: E: detect-parse: protocol "dnp3" cannot be used in a signature.  Either detection for this protocol is not yet supported OR detection has been disabled for protocol through the yaml option app-layer.protocols.dnp3.detection-enabled
Jul 22 10:33:55 nixos suricata[23721]: E: detect: error parsing signature "alert dnp3 any any -> any any (msg:"SURICATA DNP3 Request flood detected";        app-layer-event:dnp3.flooded; classtype:protocol-command-decode; sid:2270000; rev:2;)" from file /var/lib/suricata/rules/suricata.rules at line 128
Jul 22 10:33:55 nixos suricata[23721]: E: detect-parse: protocol "dnp3" cannot be used in a signature.  Either detection for this protocol is not yet supported OR detection has been disabled for protocol through the yaml option app-layer.protocols.dnp3.detection-enabled
Jul 22 10:33:55 nixos suricata[23721]: E: detect: error parsing signature "alert dnp3 any any -> any any (msg:"SURICATA DNP3 Length too small";        app-layer-event:dnp3.len_too_small; classtype:protocol-command-decode; sid:2270001; rev:3;)" from file /var/lib/suricata/rules/suricata.rules at line 129
Jul 22 10:33:55 nixos suricata[23721]: E: detect-parse: protocol "dnp3" cannot be used in a signature.  Either detection for this protocol is not yet supported OR detection has been disabled for protocol through the yaml option app-layer.protocols.dnp3.detection-enabled
Jul 22 10:33:55 nixos suricata[23721]: E: detect: error parsing signature "alert dnp3 any any -> any any (msg:"SURICATA DNP3 Bad link CRC";        app-layer-event:dnp3.bad_link_crc; classtype:protocol-command-decode; sid:2270002; rev:2;)" from file /var/lib/suricata/rules/suricata.rules at line 130
Jul 22 10:33:55 nixos suricata[23721]: E: detect-parse: protocol "dnp3" cannot be used in a signature.  Either detection for this protocol is not yet supported OR detection has been disabled for protocol through the yaml option app-layer.protocols.dnp3.detection-enabled
Jul 22 10:33:55 nixos suricata[23721]: E: detect: error parsing signature "alert dnp3 any any -> any any (msg:"SURICATA DNP3 Bad transport CRC";        app-layer-event:dnp3.bad_transport_crc; classtype:protocol-command-decode; sid:2270003; rev:2;)" from file /var/lib/suricata/rules/suricata.rules at line 131
Jul 22 10:33:55 nixos suricata[23721]: E: detect-parse: protocol "dnp3" cannot be used in a signature.  Either detection for this protocol is not yet supported OR detection has been disabled for protocol through the yaml option app-layer.protocols.dnp3.detection-enabled
Jul 22 10:33:55 nixos suricata[23721]: E: detect: error parsing signature "alert dnp3 any any -> any any (msg:"SURICATA DNP3 Unknown object";        app-layer-event:dnp3.unknown_object; classtype:protocol-command-decode; sid:2270004; rev:2;)" from file /var/lib/suricata/rules/suricata.rules at line 132
</pre>

I also couldn't find a compile option to enable/disable a protocol.

Since DNP3 is such a rare protocol that is most commonly used in industrial control systems (a place where I can't imagine using NixOS at the moment), I don't think it's necessary to implement this right now. What are your thoughts on this? @numinit
