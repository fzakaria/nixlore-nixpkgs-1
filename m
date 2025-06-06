From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Fri, 06 Jun 2025 16:04:49 +0000
Message-ID: <400194.r2905375920@nixpkgs.nixlore.dev>
In-Reply-To: <400194@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#pullrequestreview-2905375920
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you so much, this works. Tested with:
- `accessToken`
- `web.synapseHTTPAntispam.authorization`
- `services.draupnir.settings.web.enabled = true;`
- `services.draupnir.settings.web.synapseHTTPAntispam.enabled = true;`

Example config:
```
{
  services.matrix-synapse = {
    ...
    plugins = with config.services.matrix-synapse.package.plugins; [
        synapse-http-antispam
    ];
    modules = [
      {
        # https://the-draupnir-project.github.io/draupnir-documentation/bot/synapse-http-antispam
        # https://github.com/maunium/synapse-http-antispam
        module = "synapse_http_antispam.HTTPAntispam";
        config = {
          base_url = "http://${config.services.draupnir.settings.web.address}:${toString config.services.draupnir.settings.web.port}/api/1/spam_check";
          authorization_path = "<http-antispam-authorization-file>";
          enabled_callbacks = [
            "check_event_for_spam"
            "user_may_invite"
            "user_may_join_room"
          ];
          fail_open = {
            check_event_for_spam = true;
            user_may_invite = true;
            user_may_join_room = true;
          };
          async = {
            check_event_for_spam = true;
          };
        };
      }
    ];
  };

  services.draupnir = {
    enable = true;
    secrets = {
      accessToken = "<access-token-file>";
      web.synapseHTTPAntispam.authorization = "<http-antispam-authorization-file>";
    };
    settings = {
      # https://github.com/the-draupnir-project/Draupnir/blob/main/config/default.yaml
      homeserverUrl = "<homeserver-url>";
      managementRoom = "#moderators:example.org";
      protectAllJoinedRooms = true;
      recordIgnoredInvites = true;
      automaticallyRedactForReasons = [
        "*spam"
        "advertising"
      ];
      web = {
        enabled = true;
        port = 8080;
        address = "127.0.200.101";
        abuseReporting.enabled = true;
        synapseHTTPAntispam.enabled = true;
      };
    };
  };
}
```

Reviewed-by: teutat3s <teutat3s@users.noreply.github.com>
