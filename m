From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default port value in Nebula service causes issues on local networks / lighthouse inside same NAT
Date: Thu, 04 Jan 2024 02:46:35 +0000
Message-ID: <277066.c1876235734@nixpkgs.nixlore.dev>
In-Reply-To: <277066@nixpkgs.nixlore.dev>
References: <277066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277066#issuecomment-1876235734
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The value of `port` should be required, with a link to Nebula docs: https://nebula.defined.net/docs/config/listen/#listenport

Based on those docs, I think we can solve this without requiring the user to specify the port.

> `port` is the UDP port nebula should use on a host. For a lighthouse node, the port should be defined, conventionally to `4242`, however using port 0 or leaving `port` unset will dynamically assign a port and is recommended for roaming nodes. Using 0 on lighthouses and relay hosts will likely lead to connectivity issues.

Since we know whether a node is a lighthouse via `services.nebula.networks.<name>.isLighthouse`, we could implement a behavior where `port` defaults to `4242` for lighthouses and `0` for non-lighthouses:
```
listen.port = mkOption {
  type = types.port;
  default = if cfg.services.nebula.networks.<name>.isLighthouse then 4242 else 0;
  description = lib.mdDoc "Port number to listen on.";
};
```
I'm not sure how to get the `<name>` for this, though. Maybe if the options were `rec`, then we could just refer to `isLighthouse`? We'd probably also want to include `isRelay`.

@numinit Thoughts?
