From: "Patricol" <Patricol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant secretsFile changes wrt special characters
Date: Tue, 17 Sep 2024 21:43:32 +0000
Message-ID: <342140.c2356988236@nixpkgs.nixlore.dev>
In-Reply-To: <342140@nixpkgs.nixlore.dev>
References: <342140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342140#issuecomment-2356988236
X-GitHub-Login: Patricol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Narrowing it down more:

`#` is active (meaning it comments out the rest of the psk), whether escaped with `\` or not, unless enclosed in `""`; but the `""` are still treated literally.

(Examples below contain 70 numbers; to pad and reach the error. Desired output would be `length 75`.)

`psk_ssid=1234567890123456789012345678901234567890123456789012345678901234567890#blah` gives `Unexpected PSK length 70`.
`psk_ssid="1234567890123456789012345678901234567890123456789012345678901234567890#blah"` gives `Unexpected PSK length 77`.
`psk_ssid='1234567890123456789012345678901234567890123456789012345678901234567890#blah'` gives `Unexpected PSK length 71`.
`psk_ssid=\"1234567890123456789012345678901234567890123456789012345678901234567890#blah\"` gives `Unexpected PSK length 79`.
`psk_ssid=1234567890123456789012345678901234567890123456789012345678901234567890"#blah` gives `Unexpected PSK length 71`(!).
`psk_ssid=1234567890123456789012345678901234567890123456789012345678901234567890"#"blah` gives `Unexpected PSK length 77`.

Edit: due to the nature of the problem, I was offline until right before posting this; so I missed all the last comments. Will catch up.
