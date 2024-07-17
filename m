From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: Enable tests
Date: Wed, 17 Jul 2024 10:28:11 +0000
Message-ID: <326842.c2232972620@nixpkgs.nixlore.dev>
In-Reply-To: <326842@nixpkgs.nixlore.dev>
References: <326842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326842#issuecomment-2232972620
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR causes a build failure on aarch64-linux and darwin. 

On aarch64-linux theses tests are failing: 
```
    smtp::inbound::antispam::antispam
    smtp::inbound::dmarc::dmarc
    smtp::inbound::milter::milter_session
    smtp::inbound::milter::mta_hook_session
    smtp::inbound::sign::sign_and_seal
    smtp::inbound::throttle::throttle_inbound
    smtp::management::queue::manage_queue
    smtp::outbound::dane::dane_verify
    smtp::outbound::extensions::extensions
    smtp::outbound::fallback_relay::fallback_relay
    smtp::outbound::ip_lookup::ip_lookup_strategy
    smtp::outbound::lmtp::lmtp_delivery
    smtp::outbound::mta_sts::mta_sts_verify
    smtp::outbound::throttle::throttle_outbound
    smtp::outbound::tls::starttls_optional
    smtp::queue::concurrent::concurrent_queue
    smtp::queue::dsn::generate_dsn
    smtp::reporting::analyze::report_analyze
```
Hydra build log: https://hydra.nixos.org/build/266356242/nixlog/1
