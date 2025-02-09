From: "Thomas Sanchez" <me@thomas-sanchez.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] stirling-pdf: 0.45.0 -> 0.46.2
Date: Sun, 09 Feb 2025 15:37:03 +0000
Message-ID: <380655.patch.c794b52723ba@nixpkgs.nixlore.dev>
In-Reply-To: <380655@nixpkgs.nixlore.dev>
References: <380655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380655/commits/c794b52723ba2b417be2d3b167c52b0831718dac
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stirling-pdf/deps.json        | 1312 ++++++++---------
 pkgs/by-name/st/stirling-pdf/package.nix      |    4 +-
 .../remove-props-file-timestamp.patch         |   13 +-
 3 files changed, 657 insertions(+), 672 deletions(-)

diff --git a/pkgs/by-name/st/stirling-pdf/deps.json b/pkgs/by-name/st/stirling-pdf/deps.json
index f23fb76600b0..2f94b184bbe3 100644
--- a/pkgs/by-name/st/stirling-pdf/deps.json
+++ b/pkgs/by-name/st/stirling-pdf/deps.json
@@ -88,23 +88,23 @@
    "module": "sha256-IFNqlfL+sr9DBRKMaq7Lb9idxFeYqchfJgK4qAnXUNs=",
    "pom": "sha256-Q1z/VXiZht7arXF/aPuo1UgklHhWLc2EsirU1lZvRAs="
   },
-  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/7.0.2": {
-   "pom": "sha256-7R3td6KWpv4hpQJ5ySbAe+FK98CMJDfTaFxw/Pa7oC0="
+  "com/diffplug/spotless#com.diffplug.spotless.gradle.plugin/7.0.3": {
+   "pom": "sha256-G25I1Qmw5W6lqm5g/WrjWt1JWO7i6UOFt6ggVSS9Dy4="
   },
-  "com/diffplug/spotless#spotless-lib-extra/3.0.2": {
-   "jar": "sha256-sOd3RtYz1EXnhImsPQitLqGzU3xNBk5KvkbMQtYjA+s=",
-   "module": "sha256-vSVeQkQbWRehU8U9z5fP08IEevN2zF3Yu1Z/aEAWtFk=",
-   "pom": "sha256-IVesGayscKzQRQH8WbvJZNsZD1tx5O1e/s6o5c9o7Os="
+  "com/diffplug/spotless#spotless-lib-extra/3.1.1": {
+   "jar": "sha256-fN3VetBQax5U7QpxutM3/+ufG0DOKUWMexiDjp4pey0=",
+   "module": "sha256-p3l5JAxQdzDGHS0+7xZaEO9OXualIZWEaqqnF1dIa8M=",
+   "pom": "sha256-LVoH4iU7AEVspY6ZAG+e7i6JsYLnU8sXaRvfFbUVjuA="
   },
-  "com/diffplug/spotless#spotless-lib/3.0.2": {
-   "jar": "sha256-P5p/38WwOsIIlINBcJEMFcTyuE7UzjZ3iYowetWJg3w=",
-   "module": "sha256-E1WLrsCR6gDxYmXNNSOBePT+ejv61zXel214XUF/ss0=",
-   "pom": "sha256-jxtFo4m6Jeel8DvZ8KS9BKp+dHXgku6C1VUJYrLPdV8="
+  "com/diffplug/spotless#spotless-lib/3.1.1": {
+   "jar": "sha256-3sJyfKfWFxAKI6RFlB/fopWAAITGjefM9aPHtuczBpE=",
+   "module": "sha256-hkpe+SmvEsSkbReM7WJo6SM9gcokkBnuwAVnfs8fHnc=",
+   "pom": "sha256-1y1Ix+INJRUU9dewaUAGVOTNRd6F95RewhUoWAJcMZc="
   },
-  "com/diffplug/spotless#spotless-plugin-gradle/7.0.2": {
-   "jar": "sha256-WaNMT4SkjUyNkp4viZBjaeZUduwEmaQ96Hw+QSeXfNU=",
-   "module": "sha256-rxC8mydsNqlNcRh+kVhwJ1yyRVZTntzqGYpYL30Tsws=",
-   "pom": "sha256-JyVoPfbvTNSIr+sgANqJIpQcqQ513D49uFIupxWKaMQ="
+  "com/diffplug/spotless#spotless-plugin-gradle/7.0.3": {
+   "jar": "sha256-spmAT2Wh/Lmud1f9bi42mIaR8lcCr4a9Vga2uv5SBsg=",
+   "module": "sha256-jRMTSN3tGgWeJucFYNHkNwdBCPtJ3X31wgN3FMWl/Ys=",
+   "pom": "sha256-bzyta24QTa6vcWJXgb1NtawmYhbkZHaTHUw5AkcrCJ8="
   },
   "com/fasterxml#oss-parent/61": {
    "pom": "sha256-NklRPPWX6RhtoIVZhqjFQ+Er29gF7e75wSTbVt0DZUQ="
@@ -345,23 +345,23 @@
   "org/apache/httpcomponents#httpcomponents-parent/13": {
    "pom": "sha256-5Ch4ZwNYVsc3QgNo3VhuXlfnAgmBNYQM89c+nINj17M="
   },
-  "org/apache/httpcomponents/client5#httpclient5-parent/5.4.2": {
-   "pom": "sha256-d2r5CnR0EULt8vvx+XpMAwrl+QT8PW2H6PNOilmb4Ug="
+  "org/apache/httpcomponents/client5#httpclient5-parent/5.4.3": {
+   "pom": "sha256-5jResynLh+7FgrEPKWsZh5O9FrW1QfTHsf/tnF8UDdg="
   },
-  "org/apache/httpcomponents/client5#httpclient5/5.4.2": {
-   "jar": "sha256-oKnc02lqYoH4LjktOapnS/lmJJZgVBHeKgDURDWn+yY=",
-   "pom": "sha256-Uzeacw5Oy6ug1EvSqXPlqxtjI958xHxPEAmmZmjiPmU="
+  "org/apache/httpcomponents/client5#httpclient5/5.4.3": {
+   "jar": "sha256-c54DVnnGjhXvqTtEyAikU7yY6qwXIuWoDKsVwCYiMCI=",
+   "pom": "sha256-mVG7RlyhWOb6UEtR4GGe2JTMjQwjL0YKftYVBiiY4S0="
   },
-  "org/apache/httpcomponents/core5#httpcore5-h2/5.3.3": {
-   "jar": "sha256-oSH0sU7FJeVOKbn123uT9Kl+CId06BxxQ7UZj2fYG+w=",
-   "pom": "sha256-DG+UMCpWYarEjlb6GiyYSNTYyEqTgBa5lvV11y5lyP8="
+  "org/apache/httpcomponents/core5#httpcore5-h2/5.3.4": {
+   "jar": "sha256-H7TzTkthLnwSetaTM1WDWHhQsXzpscNm+d4cpJ/ix4E=",
+   "pom": "sha256-zsGQjdjoavkI22E/I6CTt1lgvEpcaI5X9u9BmYtsUos="
   },
-  "org/apache/httpcomponents/core5#httpcore5-parent/5.3.3": {
-   "pom": "sha256-GpQSCJ6gfk/7CvecgWsepVXpx/aoYZvhCajdGWUVQJA="
+  "org/apache/httpcomponents/core5#httpcore5-parent/5.3.4": {
+   "pom": "sha256-Iyuj6AizQJPByLh2XNvqSQ4FrLfK9KQTbh9HDIykrOw="
   },
-  "org/apache/httpcomponents/core5#httpcore5/5.3.3": {
-   "jar": "sha256-CHt66b3p01GLS10G81YNf9DbBAmGVedrZOeRdzhH1QM=",
-   "pom": "sha256-23qZ78VZF+iY4vdeZAbqWhpMyMcQPoo5zdyFsdPzFCk="
+  "org/apache/httpcomponents/core5#httpcore5/5.3.4": {
+   "jar": "sha256-8rL9egFk6MMSDNhDe8n+pDkjnhZcFyYrPpB9qn6Xn4A=",
+   "pom": "sha256-NMsQqf+CzT+yBfasdsfpHrazHyL4wnSJUtvbm2ZXpbc="
   },
   "org/awaitility#awaitility-kotlin/4.0.3": {
    "jar": "sha256-66iiOFFxL0WzGvZ/gwbHYC/0TaAh0UZwl/41LeVlo9s=",
@@ -385,9 +385,17 @@
    "jar": "sha256-Q/kvOttoGl8wBrl56NNBwSqM/YAp8ofEK88KgDd1Za4=",
    "pom": "sha256-BVlUQr62ogYQi2c6qcZpLIPkHfGDF33GcROxzD9Sgd0="
   },
-  "org/eclipse/platform#org.eclipse.osgi/3.18.500": {
-   "jar": "sha256-gLJ11YN5cjspHqZQJJzDgJyPELNPeKr5iBMs1tQ0q04=",
-   "pom": "sha256-4o9b4Azk7Sx+SAnsrQW5UwfzWhflhWAHhri97juk2Wg="
+  "org/eclipse/platform#org.eclipse.osgi/3.23.0": {
+   "jar": "sha256-GsETVBoZ8McsBCH7JAWN78p+PG8oLl7nPxTSdoqa5lM=",
+   "pom": "sha256-tbuXndaxJrjJ1cDVe3aQyhZ0Bz0oQQk7lsWxz0QHEyk="
+  },
+  "org/gradle/toolchains#foojay-resolver/1.0.0": {
+   "jar": "sha256-eLhqR9/fdpfJvRXaeJg/2A2nJH1uAvwQa98H4DiLYKg=",
+   "module": "sha256-YZDPDkLmZMEeGsCnhWmasCtUnOo0OSxnnzbYosVQ/Lk=",
+   "pom": "sha256-m8SLSeQi2e2rw5asGNiwQd/CIhLX+ujjVmfShdSBApo="
+  },
+  "org/gradle/toolchains/foojay-resolver-convention#org.gradle.toolchains.foojay-resolver-convention.gradle.plugin/1.0.0": {
+   "pom": "sha256-8TMkmhh1Suah0nAdANhJsa+6ewaD3bX8GxinAHHOwvo="
   },
   "org/hamcrest#hamcrest/2.1": {
    "jar": "sha256-upOy46ViMiukMvChtTrdzFXLGIJTMZoCDtd/gk5pIFA=",
@@ -457,6 +465,10 @@
    "module": "sha256-hkd6vPSQ1soFmqmXPLEI0ipQb0nRpVabsyzGy/Q8LM4=",
    "pom": "sha256-Sj/8Sk7c/sLLXWGZInBqlAcWF5hXGTn4VN/ac+ThfMg="
   },
+  "org/junit#junit-bom/5.11.3": {
+   "module": "sha256-S/D1PO6nx5D9+9JNujyeBM3FGGQnnuv8V6qkc+vKA4A=",
+   "pom": "sha256-8T3y5Mrx/rzlZ2Z+fDeBAaAzHVPRMk1uLf467Psfd3Q="
+  },
   "org/junit#junit-bom/5.11.4": {
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
@@ -489,27 +501,27 @@
   "org/slf4j#slf4j-parent/2.0.13": {
    "pom": "sha256-Z/rP1R8Gk1zqhWFaBHddcNgL/QOtDzdnA1H5IO0LtYo="
   },
-  "org/sonarqube#org.sonarqube.gradle.plugin/6.0.1.5171": {
-   "pom": "sha256-eg0FryT8MszWBHJh5skpCifsX++1GlIyfpym74oMhWc="
+  "org/sonarqube#org.sonarqube.gradle.plugin/6.2.0.5505": {
+   "pom": "sha256-rRX6asDkCqfgmJL045PDyIR67586wRdnC3CBNitu7wI="
   },
-  "org/sonarsource/parent#parent/77.0.0.2082": {
-   "pom": "sha256-AoNvJjQJkX0VZT1dJniuCCEz7G3+fXheQdM9Dx03v3g="
+  "org/sonarsource/parent#parent/83.0.0.2369": {
+   "pom": "sha256-01GmWHGSs8N+88VSW4MZ/vE4M7YwCZCBwCfiHWMzfv0="
   },
-  "org/sonarsource/scanner/gradle#sonarqube-gradle-plugin/6.0.1.5171": {
-   "jar": "sha256-0ic2EjWZ4BV583ltQ1kRUI5ksYvcUfekJWMugGeJa5w=",
-   "module": "sha256-5iB4o4Vu/5xtSdeEkaNYTHWUw79cE0u3sabj1u/UY1Y=",
-   "pom": "sha256-f5IoG31hCjhmAF/vB/bai7j2zI9zx1zK8YfNqlhm7rQ="
+  "org/sonarsource/scanner/gradle#sonarqube-gradle-plugin/6.2.0.5505": {
+   "jar": "sha256-AASeHrIg9xk201Rd0miPz/fcOGHrrA/xUXzb/Adfzsw=",
+   "module": "sha256-aleCEUMj0+oH72M1erpslMqtXufC0aXpEyZVlC0qOe0=",
+   "pom": "sha256-JjZuG1SxZHGRM3542RDMTfJZ5e/95pBmfZgxuGXWgPM="
   },
-  "org/sonarsource/scanner/lib#sonar-scanner-java-library-batch-interface/3.1.1.261": {
-   "jar": "sha256-Kzsy65groOpyre0pM4/hghMvtMZXJW67ojpSaqQLWP8=",
-   "pom": "sha256-YKHCePJLFAgY+D/igBguXnxLLqs4Y44hBtFmDRF/3Nk="
+  "org/sonarsource/scanner/lib#sonar-scanner-java-library-batch-interface/3.3.1.450": {
+   "jar": "sha256-rb/vIFOVek6WOdtpcwuoOgkKX4+hzDQkoSLCxmYyl9k=",
+   "pom": "sha256-s9e6R9/C3hzJ5M8GLfxQF6Oy40ZtNgmOYc6fVBR7hfQ="
   },
-  "org/sonarsource/scanner/lib#sonar-scanner-java-library-parent/3.1.1.261": {
-   "pom": "sha256-07k6IFpgASkDSN0GdDU9rWJpcISUQnco1XeBf4hkDC4="
+  "org/sonarsource/scanner/lib#sonar-scanner-java-library-parent/3.3.1.450": {
+   "pom": "sha256-fXPto/IKWRpHm2VuTG1WI6N0BWcqw+LL9QsaD+s3TEk="
   },
-  "org/sonarsource/scanner/lib#sonar-scanner-java-library/3.1.1.261": {
-   "jar": "sha256-rbL/v1VCslYOIxk2df7MiNkJlfzFM7CFHK2j4ia9aOY=",
-   "pom": "sha256-ocE4+H7xU+rf1+zQqiKFjyM1iXAtW/Zig9/bTZytD18="
+  "org/sonarsource/scanner/lib#sonar-scanner-java-library/3.3.1.450": {
+   "jar": "sha256-zSlBpxpwWpbBgeEJA/Lk94cIfrfknZm22tpAjcXdkXY=",
+   "pom": "sha256-Aj134k5b/jwVDgAleeVoTBAdXB3HqGAXPtL+3L1hUic="
   },
   "org/sonatype/oss#oss-parent/5": {
    "pom": "sha256-FnjUEgpYXYpjATGu7ExSTZKDmFg7fqthbufVqH9SDT0="
@@ -528,33 +540,33 @@
   "org/springdoc/openapi-gradle-plugin#org.springdoc.openapi-gradle-plugin.gradle.plugin/1.9.0": {
    "pom": "sha256-tl5WbBE1MB1a3ZBIt2+eSkYygpKKJ27CMFDL64QIWd0="
   },
-  "org/springframework#spring-core/6.2.5": {
-   "jar": "sha256-TO4Czy0CJ8Hxv7l8Ltwp06+DuTyD0Is45Zh8P6D+Tx4=",
-   "module": "sha256-L8IU0itA9AB9/adE+FHn755yjRgoYFfw9ZTrlUvIriA=",
-   "pom": "sha256-K2lVoWZQfbOAVQK84ifbJ4+s37ynyqM6cThHhw4B8oI="
+  "org/springframework#spring-core/6.2.6": {
+   "jar": "sha256-d2KPuou40Fm+D7NVqXFv77gItcfZ7ZxXSkomQUBAQ1I=",
+   "module": "sha256-EsBGMpbwEoFrgvTpOXqkdHrj3g6KE6ksNGLARgwd3Jc=",
+   "pom": "sha256-8Au6GX8JRAUsuQARNpJBaibtMMMUNkbqXJujXkNCcBw="
   },
-  "org/springframework#spring-jcl/6.2.5": {
-   "jar": "sha256-T5ORX6sQwU3zuQBUz9XRwBop3vWbbiXA8z2erE/+wHk=",
-   "module": "sha256-XmoAS9bTzk9i7in2ByXOmGmn9q3uqHiA6oGj/CPCPRI=",
-   "pom": "sha256-8t98qvowo7Ku34ViqGh0RsJUMviNNvGwt3+keA7nxr0="
+  "org/springframework#spring-jcl/6.2.6": {
+   "jar": "sha256-0XNXrA0/CNibeABNZr0t34oI1Ej/8mmBuvMk55GoU5I=",
+   "module": "sha256-Y+dV4bYsm+Tlb72iR9r4A9xZnCVX0f8EKHO+DJohR6I=",
+   "pom": "sha256-t7p5PSCaef8RU2+h2kBVBHU6vZT/rJRy2R+0lAiv66s="
   },
-  "org/springframework/boot#org.springframework.boot.gradle.plugin/3.4.4": {
-   "pom": "sha256-Hf1lJt1GlYHQ1jrd1225jKD1knmiINxApZsRvNHJEkM="
+  "org/springframework/boot#org.springframework.boot.gradle.plugin/3.4.5": {
+   "pom": "sha256-7j5NXuzpqOwV3mGiT8s6pkrm+rs0zvQBWZCvx5j80HQ="
   },
-  "org/springframework/boot#spring-boot-buildpack-platform/3.4.4": {
-   "jar": "sha256-lmDNqob4rSIKcIJFcjsOKGBQyITOKv9hhdpFOUZZw/w=",
-   "module": "sha256-JyTPS5Ubyju6vPNNHeh+U1U866OasPJ42TVbZ/wah8g=",
-   "pom": "sha256-1ezt4zuJ/xGImOuYeR5a86QUwvJKJOKAR7bgKrC55RM="
+  "org/springframework/boot#spring-boot-buildpack-platform/3.4.5": {
+   "jar": "sha256-oeYrEsDa+XZZAQzuU+nSmdfnHbHt3kJym5zXga7hkOQ=",
+   "module": "sha256-FDeoWiIVMOenXkAoqxRr/YZV/GKOqQmM+ijL3qmUxzw=",
+   "pom": "sha256-QP2gmZt5lPqzf40yQB7XU4QuX5J2QNKyd3KHgQYKrf4="
   },
-  "org/springframework/boot#spring-boot-gradle-plugin/3.4.4": {
-   "jar": "sha256-aHbhy0xWekvrAtGDH6rxe0G4gfX2acarshLU1VHGOCQ=",
-   "module": "sha256-G4T/5dOIbasfYuJmtHF5PNhlxLYOpDUuJlMD+qtCoq4=",
-   "pom": "sha256-dqoxfADGPFeHN7oKh/kE7Dsc89RTCRaRVd7okJYI/1w="
+  "org/springframework/boot#spring-boot-gradle-plugin/3.4.5": {
+   "jar": "sha256-pjD8mJEbGsIhEPhujNJSYMZ1E8+hKpxJRQBVFb7fbbA=",
+   "module": "sha256-t6uXeyREh23wkIUfFo6YJT85XLQk239kTLtQJ0O6dL8=",
+   "pom": "sha256-H9Y2y7i8zd2sMQNbZNeWmopGws1UuU7OtrdlkYQwQAg="
   },
-  "org/springframework/boot#spring-boot-loader-tools/3.4.4": {
-   "jar": "sha256-Ww0fHB1gD3AMbSC3TAT26CWz8Wbd0huV0ZMMBN+a9fc=",
-   "module": "sha256-q0vSs/CphMZBlCmxK18WzgmkASjM7omFWWf8VriUKso=",
-   "pom": "sha256-t1a6bsjKt7SaRvCPn13Htd7hIEmKyM0TATdF0poG2XI="
+  "org/springframework/boot#spring-boot-loader-tools/3.4.5": {
+   "jar": "sha256-S6kGh8gc2CSUMoRuQtC2rtfEQktG0sa7Xx0WhuIR668=",
+   "module": "sha256-fWPwx8TMlzrocHK6c7Wh/NP3mMBlLLzQDRyGKFPvmM8=",
+   "pom": "sha256-O6D+wGKN0JCbBh3Z0mrsSYRyF/bkJvZo+8LxCJdDZ9A="
   },
   "org/tomlj#tomlj/1.0.0": {
    "jar": "sha256-Mml8dWeykhxHNnioILE/xkcAqoe7FFdu60jQ7VhHz9Q=",
@@ -593,9 +605,6 @@
    "jar": "sha256-cgI4UPOCtJ2FbfvKbBKym87l6gmJQEQleG4UbkuUXIo=",
    "pom": "sha256-rGVzfL3JyqjoTXZ4A1TVHUPAsV6oF7HOXAlr/4wMR7Q="
   },
-  "com/datastax/oss#java-driver-bom/4.15.0": {
-   "pom": "sha256-XJ4x7/lc83XFvf/4XOKCh9Wa/PUTS05qJKdj2xcaXmc="
-  },
   "com/drewnoakes#metadata-extractor/2.19.0": {
    "jar": "sha256-5Ru0VO0I6iv8w60UfQiK0apzqZngByVj+K5QAhovyts=",
    "pom": "sha256-fqXDxPtl2ERBve2oMsDprgToozurEcr4J6tOWXtjsu0="
@@ -604,9 +613,6 @@
    "jar": "sha256-y4aPIxxczrideV6gDm4bepO49Kwc4di+dt3jIt/0oEY=",
    "pom": "sha256-ZHEa3vDskvH2zap7LqwGsuVmekppkez7i/rEZoHVuTE="
   },
-  "com/fasterxml#oss-parent/50": {
-   "pom": "sha256-9dpV3XuI+xcMRoAdF3dKZS+y9FgftbHQpfyGqhgrhXc="
-  },
   "com/fasterxml#oss-parent/56": {
    "pom": "sha256-/UkfeIV0JBBtLj1gW815m1PTGlZc3IaEY8p+h120WlA="
   },
@@ -619,9 +625,6 @@
   "com/fasterxml/jackson#jackson-base/2.18.3": {
    "pom": "sha256-1bv9PIRFIw5Ji2CS3oCa/WXPUE0BOTLat7Pf1unzpP0="
   },
-  "com/fasterxml/jackson#jackson-bom/2.15.2": {
-   "pom": "sha256-Hq1jAlXEiMUbXgq1YMdsI3GtJq422t8JKcUmVy6ls4s="
-  },
   "com/fasterxml/jackson#jackson-bom/2.17.2": {
    "pom": "sha256-H0crC8IATVz0IaxIhxQX+EGJ5481wElxg4f9i0T7nzI="
   },
@@ -634,9 +637,6 @@
   "com/fasterxml/jackson#jackson-bom/2.18.3": {
    "pom": "sha256-8dTGrrMhGGUMgF/pu8XulA+o8s19DwT6Q2BVHponspA="
   },
-  "com/fasterxml/jackson#jackson-parent/2.15": {
-   "pom": "sha256-bN+XvGbzifY+NoUNL1UtEhZoj45aWHJ9P2qY7fhnXN4="
-  },
   "com/fasterxml/jackson#jackson-parent/2.17": {
    "pom": "sha256-rubeSpcoOwQOQ/Ta1XXnt0eWzZhNiSdvfsdWc4DIop0="
   },
@@ -708,9 +708,9 @@
   "com/fathzer#javaluator-parent-pom/1.0.1": {
    "pom": "sha256-YRV0qFwGU9vwoDS7iJ9LrCZr0oZz6EZ2w2o6TNqWLfg="
   },
-  "com/fathzer#javaluator/3.0.5": {
-   "jar": "sha256-kRfz3GEP5z7oe7YtQRjxjpK4+lfj6U+sa+vDVL3aTJk=",
-   "pom": "sha256-y1S3+s1i4tvFhS2gx773uFnMeK+5Q3lTRiC2bxzLpr0="
+  "com/fathzer#javaluator/3.0.6": {
+   "jar": "sha256-8tKeGgIJWzL83AfdwzO+mKAQ0SlmrexmxdxJ6IhMwkQ=",
+   "pom": "sha256-QffAJLgEtmsGR52DyISaWvk73AnuDNxnkdCkr0HGJhE="
   },
   "com/fathzer#parent-pom/1.0.8": {
    "pom": "sha256-zRQ6tSZOnHOx0gQmT1GKVaAZpmgdV/J5C+s9s90sPCA="
@@ -818,27 +818,17 @@
    "jar": "sha256-/ulOrlxDiOHef7qE462iuS0Xu7soxjDUJYpvBhXB8wM=",
    "pom": "sha256-lusqwKOmi0Q3mu+oa2yc+RSDQI7OAafKUbbUL0NTE2k="
   },
-  "com/opencsv#opencsv/5.10": {
-   "jar": "sha256-55J+uabU+KNIpSCQfbsI2mKDpESKu5vZ7y+VDXu5ULA=",
-   "pom": "sha256-gMuqtG1lfpLy4dGjVqENl0bc2VTVgBsLVRa2W6WF3Oc="
-  },
-  "com/oracle/database/jdbc#ojdbc-bom/21.9.0.0": {
-   "pom": "sha256-YWOUxaVc9n/ygO1pdup/MxarCdRMDin6ILZqyykKyaU="
+  "com/opencsv#opencsv/5.11": {
+   "jar": "sha256-XnD1PzBexFgvEObxuyAnBIxbHzJGod4Yx4mSYOTO78M=",
+   "pom": "sha256-TqrhhtZS3k8xIRPHKosdQipKiG+gdoLIaPcJsbG7uF8="
   },
   "com/posthog/java#posthog/1.2.0": {
    "jar": "sha256-gnEBAD2F9li1yqwPI4IQ/ySEhjR+qVSd6kvBPHWfYao=",
    "pom": "sha256-YIqAJ1xuFdnIJ7i/5RZw0LCqjy6jsgd5xT2vokFoTLo="
   },
-  "com/querydsl#querydsl-bom/5.0.0": {
-   "pom": "sha256-M9iKwC/Iwb2sEp3BGP/aOxf+lr9c+DVB3cAUoptiexs="
-  },
   "com/querydsl#querydsl-bom/5.1.0": {
    "pom": "sha256-iFPc4TLJ7OTClcf01PPCgy7uDX1EkwhwwGZvpyBDylY="
   },
-  "com/squareup/okhttp3#okhttp-bom/4.10.0": {
-   "module": "sha256-NLNP75zu3d2ihMXxVoc4lg0qU9VuHvz/jK6tPmZSpcM=",
-   "pom": "sha256-vmLpNvEMNmU+XpGVrwBVq4bMugi4/sKo773exKzu71g="
-  },
   "com/sun/activation#all/1.2.0": {
    "pom": "sha256-HYUY46x1MqEE5Pe+d97zfJguUwcjxr2z1ncIzOKwwsQ="
   },
@@ -1032,19 +1022,16 @@
    "jar": "sha256-7urpF5FxRKaKdB1MDf9mqlxcX9hVk/8he87T/Iyng7g=",
    "pom": "sha256-1dgfzCiMDYxxHDAgB8raSqmiJu0aES1LqmTLHWMiFws="
   },
-  "commons-io#commons-io/2.18.0": {
-   "jar": "sha256-88oPjWPEDiOlbVQQHGDV7e4Ta0LYS/uFvHljCTEJz4s=",
-   "pom": "sha256-Y9lpQetE35yQ0q2yrYw/aZwuBl5wcEXF2vcT/KUrz8o="
+  "commons-io#commons-io/2.19.0": {
+   "jar": "sha256-gkJokZtLYvn0DwjFQ4HeWZOwePWGZ+My0XNIrgGdcrk=",
+   "pom": "sha256-VCt6UC7WGVDRuDEStRsWF9NAfjpN9atWqY12Dg+MWVA="
   },
-  "commons-logging#commons-logging/1.3.4": {
-   "pom": "sha256-1L2jSJKqzL9PrTP8MjqKqQfvnXmYRlnaJJRMCoa/CGU="
+  "commons-logging#commons-logging/1.3.5": {
+   "pom": "sha256-zPSjA0b1AnuUlqvVYpCsJtFZq/K+ZN8SZWEdyUALnWg="
   },
   "io/dropwizard/metrics#metrics-bom/4.2.15": {
    "pom": "sha256-jeCq6KvWprh1x3JJoC2oHVFOTaKIBG/6+OFYEaPywp8="
   },
-  "io/dropwizard/metrics#metrics-bom/4.2.19": {
-   "pom": "sha256-+G9/Vev/HwNOTVHbypTh18FykokM79GdBDDugjrFxDo="
-  },
   "io/dropwizard/metrics#metrics-bom/4.2.25": {
    "pom": "sha256-glrTe4OA+ZK1FQULvZVFL4VGb+rnuFbVwVDU5fcWqOk="
   },
@@ -1055,9 +1042,6 @@
   "io/dropwizard/metrics#metrics-parent/4.2.15": {
    "pom": "sha256-R5JYxO8ApkgjX/xVwl+KHSO4d6pX9dOSO1fUZ35AKKc="
   },
-  "io/dropwizard/metrics#metrics-parent/4.2.19": {
-   "pom": "sha256-lm7hDMMMk2UClsipjkFs11IpEj1WItPcHqV+UgjVgLY="
-  },
   "io/dropwizard/metrics#metrics-parent/4.2.25": {
    "pom": "sha256-33tjcfmxVpjhI9mGHyCZyjLJ7JZtnwxgdVoqNMy/q8I="
   },
@@ -1066,37 +1050,34 @@
    "module": "sha256-yVtRSvUY7z3hT8u/D7x+a9qWbz2GKAbAUGw4VLAGASo=",
    "pom": "sha256-QS8qIbNob7S9/im6e26f3p/zjHkgX3dd4i+ixGkIAVw="
   },
-  "io/micrometer#micrometer-bom/1.11.2": {
-   "pom": "sha256-2qo2vb6vKmnTVi6A92D+f4bU02uUGsBbqhjPpGtkvhA="
+  "io/micrometer#micrometer-bom/1.14.6": {
+   "pom": "sha256-KblvkVvI3UyBLDCza1ZVtqtL4CcuC5Np9ypi2CYyKh8="
   },
-  "io/micrometer#micrometer-bom/1.14.5": {
-   "pom": "sha256-paLdeg1baH99SzFS2qClo2ru4cqyRiR1lyRFEbAwwuU="
+  "io/micrometer#micrometer-commons/1.14.6": {
+   "jar": "sha256-GLdCkjchxblxjXWNQiFsXnonN3nt/ILJPup8UKMPhjc=",
+   "pom": "sha256-mZ5FxWZh0VxnJBM05X3rJhFb00tk/Q5adlhq3VJrUlk="
   },
-  "io/micrometer#micrometer-commons/1.14.5": {
-   "jar": "sha256-6YSF/+y32Mya9Hz+Yn6ovziXkV3Q80s+OhkNaJaHW0s=",
-   "pom": "sha256-eJLWtZpradwyeterbZIJJHDLc2OgNlLpaA1B/c7pMOI="
+  "io/micrometer#micrometer-core/1.14.6": {
+   "pom": "sha256-jQAIXgppS0ViXTWAdt8jx3H9Km1pciiCFoSlosOZjpE="
   },
-  "io/micrometer#micrometer-core/1.14.5": {
-   "jar": "sha256-fAxV73/hvvW4lFNlXnaO4F/TWzgb1n+dQs/kg2IXTKU=",
-   "pom": "sha256-YHq1TfGdsoInclmotrvcP7Yg/An0rJYtLZoMiDm+EZw="
+  "io/micrometer#micrometer-core/1.15.0": {
+   "jar": "sha256-Z6cyMfGC2cIYIDZDq5FggGn4mfS4z/7/bljqvwpsaYo=",
+   "pom": "sha256-F6xWcIid2th9kE6EKRY7ZUYFOA5EwLkmeNT05e9NQT0="
   },
-  "io/micrometer#micrometer-jakarta9/1.14.5": {
-   "jar": "sha256-CMDgYd9YWDrhG0sOxmTwIF5D27FszUFXHPBoJpgjgDo=",
-   "pom": "sha256-O8WW7DAedEQ1Mpqo6rLoW0zbq+Wwo8at8eJOsGJ53bU="
+  "io/micrometer#micrometer-jakarta9/1.14.6": {
+   "jar": "sha256-siHQ04nGmhHP5BzLCSSCR/mei0giIOfh4loLbJQOgAY=",
+   "pom": "sha256-ABsUW+p+zCbQpBGOCzxHu3d9ZMvqEHEBjN/NpkgH3l8="
   },
-  "io/micrometer#micrometer-observation/1.14.5": {
-   "jar": "sha256-fPv3FKvfN3nIIP8ZcSGZrJuuA9Lw6Am6jnTDZjwSEoo=",
-   "pom": "sha256-ni5FvQMZiF4btrvQdJAEXZttynip0gLyzbzHP4ISXfI="
+  "io/micrometer#micrometer-observation/1.14.6": {
+   "jar": "sha256-o3usHDaHvMQNBXs3Rj0MDTrYwfzERWAD7xIY4YkOWAw=",
+   "pom": "sha256-7dBmn0Mb6rXvJVnzvmhOt66RioSoVaExSSNVpd4sbfI="
   },
-  "io/micrometer#micrometer-registry-prometheus/1.14.5": {
-   "jar": "sha256-d8dzJVPiNGRJIhQxIbfSfMI2ht72A0i41ohvzT7a4kc=",
-   "pom": "sha256-Y6OeLDAlmF+/7uhXTbtEimjivkxtfCtg0CWa3dbzK7Q="
+  "io/micrometer#micrometer-registry-prometheus/1.14.6": {
+   "jar": "sha256-a22xBbMd7sLmUHUWoAES4FYskpe9x14Aaq58RKX0hu4=",
+   "pom": "sha256-2VLDhOQFbPdGy2zdKYXUUXxYljpl74HNqBeHQeYDPhA="
   },
-  "io/micrometer#micrometer-tracing-bom/1.1.3": {
-   "pom": "sha256-fprbb3oR0grb8tb/f7NMCJ9FGvQdM7uRjr17kcXszJk="
-  },
-  "io/micrometer#micrometer-tracing-bom/1.4.4": {
-   "pom": "sha256-VlJh6zMDaInlrv3Q9IvH8JvV9gLmQ5/teEiIwxBGqOo="
+  "io/micrometer#micrometer-tracing-bom/1.4.5": {
+   "pom": "sha256-z2dhoUKsmUMICpM1RiJ4bcqkBcoW2YjTkFAXgaKkWsI="
   },
   "io/netty#netty-bom/4.1.115.Final": {
    "pom": "sha256-JdyLuDN9/BhsSfyM9PaltsfPQUY2L19EDaytzQ35dhs="
@@ -1104,17 +1085,10 @@
   "io/netty#netty-bom/4.1.119.Final": {
    "pom": "sha256-CDVn40YWM4soNBpaCUdd7HKmcnlppsR6JCs9Z08TW38="
   },
-  "io/netty#netty-bom/4.1.94.Final": {
-   "pom": "sha256-FLsEPt93HvaT1f9ezBRm913JFpjwSn+oIrMJPT0COdE="
-  },
   "io/opentelemetry#opentelemetry-bom-alpha/1.46.0-alpha": {
    "module": "sha256-GjQNa9goWJPXYfeHLPEsGTdswKmIW2BKC7QMAJBkD7o=",
    "pom": "sha256-e7+pLXcsgFkhRIUyfrJaoHHCjttvyp9uDWiVJNAWdYc="
   },
-  "io/opentelemetry#opentelemetry-bom/1.25.0": {
-   "module": "sha256-RHe55WRW2h7ZM64ig4bOAbusBl2bVLSZ7cKI4rumzLk=",
-   "pom": "sha256-VsipemuNS6DjaRVWdCMISrVTq++a+XTaGTXcIeXjCR8="
-  },
   "io/opentelemetry#opentelemetry-bom/1.43.0": {
    "module": "sha256-FihOwxKoOYVg114KpIBTwXZNFk6w13f8BEC5s2xOtKE=",
    "pom": "sha256-oSv8/iZgecXMvL785RIts/mbE6u6KvrSKkztn+/oxHk="
@@ -1131,17 +1105,13 @@
    "module": "sha256-pqUY8hXgvQljDZxFxSd8CrvWJ3zyMHqzkLbOFy4de4o=",
    "pom": "sha256-PiwIbtrhgrPCBlKsnuPECT2tobh5mwyQvJOZmaCEPrE="
   },
-  "io/projectreactor#reactor-bom/2022.0.9": {
-   "module": "sha256-BfI8ABvRI1lpnqe+Y6bRi03YWoqRZ/PxehkRrwI9t7k=",
-   "pom": "sha256-agI/PfE5yap6gWUR1YSSnd0PXrhIeb+i46VRTFsXYJI="
-  },
   "io/projectreactor#reactor-bom/2024.0.0": {
    "module": "sha256-q9+I0toctizFQ+OgBJvN0/40JvOfqIH6/38OEifY1S8=",
    "pom": "sha256-sPfCTHH0Hlqqku03Pm1SI6HTXuKRMDgNhehmSnhPpRY="
   },
-  "io/projectreactor#reactor-bom/2024.0.4": {
-   "module": "sha256-uG6hW/aErIvj81kWEPceNkKHJVTAh15/uPRBTA83Eww=",
-   "pom": "sha256-682HMXgOY9D7D6+jMNS1fNzcNMUKSimrdzssQv0gn88="
+  "io/projectreactor#reactor-bom/2024.0.5": {
+   "module": "sha256-2/uVz8Y5SkznrPG/Zom+QNbcC6jPybdBBhYlnWa6nsk=",
+   "pom": "sha256-XkmymStq9Z8cN7NNTHf9SFnmgYjeOIPXdpd5wSNarc0="
   },
   "io/prometheus#client_java/1.3.6": {
    "pom": "sha256-n/AOSQfYUE9Rt6u2o9wns7fLZQmOWb7Nt14TjjPHR0I="
@@ -1182,15 +1152,9 @@
   "io/prometheus#simpleclient_bom/0.16.0": {
    "pom": "sha256-r0QdMpXeEacONf6+s9kZui7RdVJ1MWMyW5VNU1lNVcM="
   },
-  "io/rest-assured#rest-assured-bom/5.3.1": {
-   "pom": "sha256-Tg5ZUuRY6U+3dZ3nFM6hy9ru/ZFSJ4Z1if6R1EKJBUg="
-  },
   "io/rest-assured#rest-assured-bom/5.5.1": {
    "pom": "sha256-LKG6f3hk22p9WQLKWlwogHp2g5upZiP+fLjoihMe6Es="
   },
-  "io/rsocket#rsocket-bom/1.1.3": {
-   "pom": "sha256-5czY/tNBW7Q4Xk0Hh+PjNiTLLHwALSVQw5eI8rubD64="
-  },
   "io/rsocket#rsocket-bom/1.1.5": {
    "pom": "sha256-Ck4TdcyMFOz+MSIZQGgXmO+Ke4r26JaONj8VwO1HjD8="
   },
@@ -1204,30 +1168,24 @@
   "io/smallrye#smallrye-build-parent/42": {
    "pom": "sha256-FBJFawNFSQ+NC00L5SnQSh1Y0Z1a2FvzHDdAwT+Q1t4="
   },
-  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.15": {
-   "jar": "sha256-2RvQjd92HA2zTvao4Ftf4/7cJrt2h4ti/aEwJLhP7Qw=",
-   "pom": "sha256-O0+45xZK8IyJMqLESv5jv2Hgc+oF/64iHNxCs3izL68="
+  "io/swagger/core/v3#swagger-annotations-jakarta/2.2.30": {
+   "jar": "sha256-Kj8W8gxlZ+Pl6aFGrO+Naqccq2i66mIVVqwtN5eOBuI=",
+   "pom": "sha256-zkarwk7RoI41icv+ZIoG6siRdcUSKr2KMAN1xMFGwqI="
   },
-  "io/swagger/core/v3#swagger-core-jakarta/2.2.15": {
-   "jar": "sha256-P+NWP4qRp84f60pqgVlN3PcJHNtPMJ6tjaNPNbezY+Q=",
-   "pom": "sha256-KqQIInyuhFI7Ey892SGRZA4Hh7gNvMCvshm9qYEV+6A="
+  "io/swagger/core/v3#swagger-core-jakarta/2.2.30": {
+   "jar": "sha256-r25tXOLOhloCK6ucyGUr37yy3EV5Y4e8sfPFwq0/oS0=",
+   "pom": "sha256-N2XJGY3xaAAipHZkBV/UhMJeEBj+lBhm9tlpdk36ri8="
   },
-  "io/swagger/core/v3#swagger-models-jakarta/2.2.15": {
-   "jar": "sha256-nsdvb7bqw4X3wJGU9aOGTXb6qDyvtBLcciaZcIvIXeo=",
-   "pom": "sha256-lYxl0r9XBqnmkVQ7CLl34MMBQfzFzEHuEYlflZ3WJqg="
+  "io/swagger/core/v3#swagger-models-jakarta/2.2.30": {
+   "jar": "sha256-6W0DFIPL2iLe6qUVe8c9bUa/zKLS6VWrVqGYsq5VaT4=",
+   "pom": "sha256-r1mbT8wHHfALCtSzZox964H8eq7Q9x4UtMC8eUo2uuI="
   },
-  "io/swagger/core/v3#swagger-project-jakarta/2.2.15": {
-   "pom": "sha256-DuEGCUZxQIy4MPJj6NidCVKzXT8oiqY6Mh6CtA9Uugg="
-  },
-  "io/zipkin/brave#brave-bom/5.15.1": {
-   "pom": "sha256-HX6AYLG4a9DsxU3Hv99gp9bgAHYaTL0zLCry1W9vvZs="
+  "io/swagger/core/v3#swagger-project-jakarta/2.2.30": {
+   "pom": "sha256-kOQyeN56U2nxatUzv+fF9NK/tLUShQdsgZIlBWFN0eE="
   },
   "io/zipkin/brave#brave-bom/6.0.3": {
    "pom": "sha256-PRo+v/lZfRbomYoQU9/MWy5fEHc+XaZhYcQ9KIymFPE="
   },
-  "io/zipkin/reporter2#zipkin-reporter-bom/2.16.3": {
-   "pom": "sha256-3hWmaeME4kB8d2agw6vuCKTsAf+JOoBJoJFo5kPFpvw="
-  },
   "io/zipkin/reporter2#zipkin-reporter-bom/3.4.3": {
    "pom": "sha256-gNbEmFeGJ2Awx5+Zt+ElDe7sob+Z0zDbXcOKh6bpkZ8="
   },
@@ -1387,14 +1345,11 @@
   "org/apache#apache/30": {
    "pom": "sha256-Y91KOTqcDfyzFO/oOHGkHSQ7yNIAy8fy0ZfzDaeCOdg="
   },
-  "org/apache#apache/32": {
-   "pom": "sha256-z9hywOwn9Trmj0PbwP7N7YrddzB5pTr705DkB7Qs5y8="
-  },
   "org/apache#apache/33": {
    "pom": "sha256-14vYUkxfg4ChkKZSVoZimpXf5RLfIRETg6bYwJI6RBU="
   },
-  "org/apache#apache/7": {
-   "pom": "sha256-E5fOHbQzrcnyI9vwdJbRM2gUSHUfSuKeWPaOePtLbCU="
+  "org/apache#apache/34": {
+   "pom": "sha256-NnGunU0GKuO7mFcxx2CIuy9vfXJU4tME7p9pC5dlEyg="
   },
   "org/apache/activemq#activemq-bom/6.1.6": {
    "pom": "sha256-FcLWnzVyE9bjsHEq+H31cfDY21mE0RSwoiD/LnSdxUQ="
@@ -1448,6 +1403,9 @@
   "org/apache/commons#commons-parent/78": {
    "pom": "sha256-Ai0gLmVe3QTyoQ7L5FPZKXeSTTg4Ckyow1nxgXqAMg4="
   },
+  "org/apache/commons#commons-parent/81": {
+   "pom": "sha256-NI1OfBMb5hFMhUpxnOekQwenw5vTZghJd7JP0prQ7bQ="
+  },
   "org/apache/commons#commons-text/1.10.0": {
    "pom": "sha256-OI3VI0i6GEKqOK64l8kdJwsUZh64daIP2YAxU1qydWc="
   },
@@ -1455,10 +1413,6 @@
    "jar": "sha256-HjI6UBEn33jtCYfzRdadZdDqf6PU+1s/hKrro6iyDzg=",
    "pom": "sha256-1GYUvcptEZXDM7qfcwzQhYXE8zKkPqe5C2A1rYBIcdg="
   },
-  "org/apache/groovy#groovy-bom/4.0.13": {
-   "module": "sha256-UMvUHEPhbMJKIJ7i2pNdeV1rN8VnNQlmtJJusxQwM6M=",
-   "pom": "sha256-M5j/NPIIMkDWY0erSnMzudi3nTqVrN8vz03DAn2B5qs="
-  },
   "org/apache/groovy#groovy-bom/4.0.22": {
    "module": "sha256-Ul0/SGvArfFvN+YAL9RlqygCpb2l9MZWf778copo5mY=",
    "pom": "sha256-Hh9rQiKue/1jMgA+33AgGDWZDb1GEGsWzduopT4832U="
@@ -1487,16 +1441,10 @@
   "org/apache/logging#logging-parent/11.3.0": {
    "pom": "sha256-pcmFtW/hxYQzOTtQkabznlufeFGN2PySE0aQWZtk19A="
   },
-  "org/apache/logging#logging-parent/7": {
-   "pom": "sha256-5YkR3J/GsXOhDlqp7bk8eZStBmAnBd0Gftz8bh6eFys="
-  },
   "org/apache/logging/log4j#log4j-api/2.24.3": {
    "jar": "sha256-W0oKDNDnUd7UMcFiRCvb3VMyjR+Lsrrl/Bu+7g9m2A8=",
    "pom": "sha256-vAXeM1M6Elmtusv8yCbNZjdqLZxO5T+4NgCfRKRbgjk="
   },
-  "org/apache/logging/log4j#log4j-bom/2.20.0": {
-   "pom": "sha256-+LtpLpWmt72mAehxAJWOg9AGG38SMlC2gSiUOhlenaE="
-  },
   "org/apache/logging/log4j#log4j-bom/2.24.2": {
    "pom": "sha256-NQKIlCeybxfvStgWgCxJtJQ/DJOXJoYdEmPlenKiMEY="
   },
@@ -1510,49 +1458,55 @@
   "org/apache/logging/log4j#log4j/2.24.3": {
    "pom": "sha256-wUG0hj/AzqtYOJShPh+eUsAfwtdYcn1nR/a5nVBA87E="
   },
-  "org/apache/pdfbox#fontbox/3.0.4": {
-   "jar": "sha256-Le7GIy9dbTsxJ2WS0xaArpcir1fSTLD3bacOK6DpnhI=",
-   "pom": "sha256-8MzDMOmyDYlXigqHArR6OZvNYojCOG10/6uPjjAoROg="
+  "org/apache/maven#maven-parent/33": {
+   "pom": "sha256-OFbj/NFpUC1fEv4kUmBOv2x8Al8VZWv6VY6pntKdc+o="
+  },
+  "org/apache/maven#maven/3.6.3": {
+   "pom": "sha256-0thiRepmFJvBTS3XK7uWH5ZN1li4CaBXMlLAZTHu7BY="
+  },
+  "org/apache/pdfbox#fontbox/3.0.5": {
+   "jar": "sha256-6KYr4t8noNRBkbZmnAsY327+UnEjLbjcuHRdXZd0dVs=",
+   "pom": "sha256-I/bas9ldDvUDM8n3ZZp0ChCwYZ3eEXbqYtyLSTU4jr4="
   },
   "org/apache/pdfbox#jbig2-imageio/3.0.4": {
    "jar": "sha256-KcspUWIvEKz2H9BlbE5vpVYhlKkJX3odJqpCbi9rF+s=",
    "pom": "sha256-KOp8SskuCYX3lqi8aJCnvviSZwetrf0eLIVsmwvho4s="
   },
-  "org/apache/pdfbox#pdfbox-io/3.0.4": {
-   "jar": "sha256-ep1HRvLhOh4i9O/kf7r5mXY8rqQXSFNa+ToB7txQ9VQ=",
-   "pom": "sha256-YLURdX737TBIv4LH2ClvcdC8RwAgEYQzqzs+OEC/jqU="
+  "org/apache/pdfbox#pdfbox-io/3.0.5": {
+   "jar": "sha256-bfPztNtP1V71AoR+pOTrxY4okIgA6G6rAxNF7+IZtwU=",
+   "pom": "sha256-NVvL5DdA/CEouNwRUQsTutOrPcet1Cnjt0q72WA3iVc="
   },
-  "org/apache/pdfbox#pdfbox-parent/3.0.4": {
-   "pom": "sha256-w5j++zUez/mTEYCNftU0bnHzVrETS9c6JQTLgXB9tFE="
+  "org/apache/pdfbox#pdfbox-parent/3.0.5": {
+   "pom": "sha256-HKnfIMk56uhgJQonn+oCoRzdK0DkJa2Q0M5Ma3d8gpY="
   },
-  "org/apache/pdfbox#pdfbox/3.0.4": {
-   "jar": "sha256-CaD/J9b4Sh3EAGDLCgHezyrU75HDa8kbmDbCVL6KrkU=",
-   "pom": "sha256-098DLfK90jT+NwMO+sNXa6Yj/Jf1ERNUxMUq13dfkOQ="
+  "org/apache/pdfbox#pdfbox/3.0.5": {
+   "jar": "sha256-8OXToeVzxwfk+8wu6OQuqModUmG9yzoFoI0hGFU8Hlo=",
+   "pom": "sha256-oFmNxJdGm9W/HEjFubAmcqJlaQG435sfG6pJy3huZYM="
   },
-  "org/apache/pdfbox#preflight/3.0.4": {
-   "jar": "sha256-v0aR1HNN9JFO1TzGjt6i/Z6ppo0Iyhh7oHTiqA2GDm4=",
-   "pom": "sha256-uzcdkEROYENB5n+78GM+ZBFO+zi4yQV3mmrF5L5XBKw="
+  "org/apache/pdfbox#preflight/3.0.5": {
+   "jar": "sha256-VbjnOQq1pEH+KHsXwB1m/dyHzo9aLyB8ALnyR/xgHoo=",
+   "pom": "sha256-CQ41b52f7RJ7CwpC9IVOMxx0lh/p/Za15G58Mds2ozg="
   },
-  "org/apache/pdfbox#xmpbox/3.0.4": {
-   "jar": "sha256-0K8/1yIvs+GDcqKO96mFlaP31F4M9a0w+RethhLB3bs=",
-   "pom": "sha256-Di6ucXVvw1IVGAhuAxd7qKFthU2nuEK0VWQx3bletr4="
+  "org/apache/pdfbox#xmpbox/3.0.5": {
+   "jar": "sha256-AXiZsvtcKvcU0wxSzKks3o8SmZq/MUDU8NXxEzT2L90=",
+   "pom": "sha256-E6MTEo+lkzyjcj8gwYKO5oJUHRRqX7BK5JtXoqYFC4s="
   },
-  "org/apache/pulsar#pulsar-bom/3.3.5": {
-   "pom": "sha256-CZnz78BPOm5NpFyV1uc0LelPTEhagT7UL7254buDixI="
+  "org/apache/pulsar#pulsar-bom/3.3.6": {
+   "pom": "sha256-DOd0NzWp3O33lLhz6idKYQYWfU/rhoRX3IPlUwMa58s="
   },
   "org/apache/santuario#xmlsec/2.3.4": {
    "jar": "sha256-VRPnQX7cHrcYitxN4DEukxVr18ptbB5gctPgAG3v/yM=",
    "pom": "sha256-Ez/s/gIYho799ZY03YaS9/Ke5uLeQynWdwDJF6OE7kA="
   },
-  "org/apache/tomcat/embed#tomcat-embed-core/10.1.39": {
-   "pom": "sha256-JtS19rDnpU3wkmk/Slw70gThqLeGLb7AYCCNI9usmMU="
+  "org/apache/tomcat/embed#tomcat-embed-core/10.1.40": {
+   "pom": "sha256-2Vldhm4WnGXh/myP3daF96n0RREhl3Exfc4yC6ynD7Y="
   },
-  "org/apache/tomcat/embed#tomcat-embed-el/10.1.39": {
-   "jar": "sha256-3pk6Worwtspkc7pZuVAm197ZPeOhaD2ft3U7e3bTjuc=",
-   "pom": "sha256-uFrOeQ2wGObr4e2pJ244LxYDJijX1Kz+zVKAlgkzPKk="
+  "org/apache/tomcat/embed#tomcat-embed-el/10.1.40": {
+   "jar": "sha256-E44bi8sGiQs4QIsIAdL0wqWjdZR6qNP8EqwvmFc9U4U=",
+   "pom": "sha256-EbOcfUagP0I80M/PUv5ndyHTwELiyYlJQ0DafMfjXsc="
   },
-  "org/apache/tomcat/embed#tomcat-embed-websocket/10.1.39": {
-   "pom": "sha256-SGMUZiaKsLBcFLJSswgd7MkhLGRaLTTjmWKiyGMdFEg="
+  "org/apache/tomcat/embed#tomcat-embed-websocket/10.1.40": {
+   "pom": "sha256-+0Ug4VaOKUhYDjcsFG0SFsbgzmsm3ctF72XtTEtGbJs="
   },
   "org/apache/velocity#velocity-engine-core/2.3": {
    "jar": "sha256-sIbO6P2Bg+JAtK/PVP447DPdjrDaQUY25b96pNmFZik=",
@@ -1564,28 +1518,25 @@
   "org/apache/velocity#velocity-master/4": {
    "pom": "sha256-eirHPJDdEEtaB+bizQPpXsKNKfO4ME891//87LBJcS4="
   },
-  "org/apache/xmlgraphics#batik-all/1.18": {
-   "jar": "sha256-5rmcnOZVmwrAVxc/EeAVcr0ImKo4i2WWN2rocbw/yE8=",
-   "pom": "sha256-ZTf86ANuf0G7iheJN2w1Vs2KlNEyrxa7KYlDMqSoSJg="
+  "org/apache/xmlgraphics#batik-all/1.19": {
+   "jar": "sha256-XcMtc9WGsStsSlRbg+tTfl48LNggqHNzCwc7LpTc9SU=",
+   "pom": "sha256-xo20Pw5lXMpnatNyaffr2V5zFtyc3vv65PKNkXbGW4s="
   },
-  "org/apache/xmlgraphics#batik/1.18": {
-   "pom": "sha256-xaC/+m0aTRYFs5xhIsy/8ImD0qdF+q9hwMi/V9u8xTg="
+  "org/apache/xmlgraphics#batik/1.19": {
+   "pom": "sha256-HRpNXZF4DjRChBp5DhBYeAVGiC6uX4NSiLEJjGhvKY4="
   },
-  "org/apache/xmlgraphics#xmlgraphics-commons/2.10": {
-   "jar": "sha256-hXry0G0ALOIXUyUEJE6o7oMa6wlP6wpHsml/GUlnEeo=",
-   "pom": "sha256-mD18XYcB8GYOiVw7TET0ORjDGaOi/Tas+TNwEJnTUgk="
+  "org/apache/xmlgraphics#xmlgraphics-commons/2.11": {
+   "jar": "sha256-GjeUjr/tqwzSks/FAH5lwvoWpwG5TCBhUnINOnOFYbw=",
+   "pom": "sha256-nK3V48G4PKnsuW32YD269E3mqblhqdqHDasG2ghYMLk="
   },
   "org/apiguardian#apiguardian-api/1.1.2": {
    "jar": "sha256-tQlEisUG1gcxnxglN/CzXXEAdYLsdBgyofER5bW3Czg=",
    "module": "sha256-4IAoExN1s1fR0oc06aT7QhbahLJAZByz7358fWKCI/w=",
    "pom": "sha256-MjVQgdEJCVw9XTdNWkO09MG3XVSemD71ByPidy5TAqA="
   },
-  "org/aspectj#aspectjweaver/1.9.23": {
-   "jar": "sha256-LxSxL6e6EJdl72yAioo8rC7uWUByP6Wp0qmUNfRAv98=",
-   "pom": "sha256-ASeiTmBszQFtN9ZDU/tYBnorIjP0HXzqYzsZ8AArzd8="
-  },
-  "org/assertj#assertj-bom/3.24.2": {
-   "pom": "sha256-EqxGrmTTYl80S79kKrVvoC4Vuu/lPvX1sGHhJLSEYgA="
+  "org/aspectj#aspectjweaver/1.9.24": {
+   "jar": "sha256-deQif7fcX5fD1Gic0cJDn02wvRjOovokLEZWzZPFmao=",
+   "pom": "sha256-JExiUSK8NBpYUYRPIvhY0Kl1WYrk3M47h/H9VIF5BkU="
   },
   "org/assertj#assertj-bom/3.26.3": {
    "pom": "sha256-4UJ5BJyPgMRzFwzVCpaD51xmjgDdNdBGX4/Y7GO0XkY="
@@ -1658,6 +1609,9 @@
    "jar": "sha256-xgDRrmG1sP8TkeAOtvs5AgHkYSw6ry3BuUBQyHhIQL4=",
    "pom": "sha256-RnLsWVmf6Yu0Gr0VJtn1KJcmr/sj/XCeNru8umM056E="
   },
+  "org/eclipse/angus#all/2.0.3": {
+   "pom": "sha256-EoyjtvoISnQ8pRwgKxqfxHCjdzm5PI9OcoVM4m+gBnI="
+  },
   "org/eclipse/angus#angus-activation-project/2.0.2": {
    "pom": "sha256-r5GIoQy4qk61/+bTkfHuIVnx6kp/2JDuaYYj5vN52PY="
   },
@@ -1665,6 +1619,10 @@
    "jar": "sha256-bdO8/8IrzoOwc3ag4uCU5JZKMZXUEY+0PjgO81Q2zB4=",
    "pom": "sha256-deViGn3IWMmW7nDGtNiE2QHRh4Ns5sZxIMr5VH5vxXE="
   },
+  "org/eclipse/angus#jakarta.mail/2.0.3": {
+   "jar": "sha256-77lGQkkzgGvG+BNnUtIv2zuoh+oFJ/+EnEdOUfezcV4=",
+   "pom": "sha256-Z5luZL2/8GcHrUq6eDp5do1iFRs2jFpbITnFuZE0vSg="
+  },
   "org/eclipse/ee4j#project/1.0.6": {
    "pom": "sha256-Tn2DKdjafc8wd52CQkG+FF8nEIky9aWiTrkHZ3vI1y0="
   },
@@ -1677,139 +1635,133 @@
   "org/eclipse/ee4j#project/1.0.9": {
    "pom": "sha256-glN5k0oc8pJJ80ny0Yra95p7LLLb4jFRiXTh7nCUHBc="
   },
-  "org/eclipse/jetty#jetty-alpn-client/12.0.18": {
-   "jar": "sha256-5Dx8Wky7YFCJg1tNc8CUdor5Zeukv/cC+QX+F1C8OEY=",
-   "pom": "sha256-mGZ/R0Cth7iUaorC/nyIIcD3merBgN5G37fIgQMoxwY="
-  },
-  "org/eclipse/jetty#jetty-alpn/12.0.18": {
-   "pom": "sha256-uRHosPQLvq3gTDcqYufCiNCHd4lMg9Bso+y/80Qpe88="
+  "org/eclipse/jetty#jetty-alpn-client/12.0.19": {
+   "jar": "sha256-r9MPFRE2WILWbcWs9bDfmoECs43iW46booa9TRdBK0Y=",
+   "pom": "sha256-3naFZ6ub32C/WPzWdCeIyVfUoyKWgaYFofk9wrgBjYo="
   },
-  "org/eclipse/jetty#jetty-bom/11.0.15": {
-   "pom": "sha256-+ksNDeuvyR9Q++wI7+RkInAzTzeOg562o1+jdqoaLPg="
+  "org/eclipse/jetty#jetty-alpn/12.0.19": {
+   "pom": "sha256-al7aZ/TqCXZtTLOPDg6nO6zQkmxl8WNISIzLlOelNqI="
   },
-  "org/eclipse/jetty#jetty-bom/12.0.18": {
-   "pom": "sha256-lEijD9eZ6wpUZCTuAmTWdQuFahMpXxtm+l7BZz88cBM="
+  "org/eclipse/jetty#jetty-bom/12.0.19": {
+   "pom": "sha256-hwwbW+ywl65hpgzkWwgsf9lgO4BFvgiPf4oclclAKnU="
   },
-  "org/eclipse/jetty#jetty-client/12.0.18": {
-   "jar": "sha256-8GHqCQR0RaeRd1kfAQPe/w4L3zUgJ0YvCUz+SG8O0w8=",
-   "pom": "sha256-jYsWmldqS368kElY4TIwfHOZB2ntM2oqnxddy9nwYi8="
+  "org/eclipse/jetty#jetty-client/12.0.19": {
+   "jar": "sha256-mnulTSq6abNAidJss6fr7JxcRSXokOVm6cJKcEGHhC4=",
+   "pom": "sha256-VCO6LLgLITR71BwbINnDmPpM56aU2ZeMOpCo4CCN+nM="
   },
-  "org/eclipse/jetty#jetty-core/12.0.18": {
-   "pom": "sha256-m0qJW6rnHuJ8TrP9J+iQNiqB5lqOXqJDw3/6QaBJez0="
+  "org/eclipse/jetty#jetty-core/12.0.19": {
+   "pom": "sha256-WlnJIoSqiWT9xOKQweakAaySfXmabfw3/eQ7GZ19ajk="
   },
-  "org/eclipse/jetty#jetty-ee/12.0.18": {
-   "jar": "sha256-wmmLkpzVotASLVyca+Xarrvj+7iYTpJYguJ3cWoUgG8=",
-   "pom": "sha256-OL1elncT/MDZra1KUc4DHtMBKV4189Sld8FPtIcpFb8="
+  "org/eclipse/jetty#jetty-ee/12.0.19": {
+   "jar": "sha256-+20XDpLFzifyeepbL5l4VrY7ZVDCNiufE3h9R+qTAvA=",
+   "pom": "sha256-EL5fw7ya0xe/vImnGUjdjdiEJBqt3uQppoFNYg6IrKs="
   },
-  "org/eclipse/jetty#jetty-http/12.0.18": {
-   "jar": "sha256-ZAz5UOutH4jVqW5GVIo0/42kGLYXHivC4w5z9JERsGg=",
-   "pom": "sha256-ugkOUMVGzQh1twAKz2/QzMPki82VcU284q+9BVLhzTw="
+  "org/eclipse/jetty#jetty-http/12.0.19": {
+   "jar": "sha256-BSICiO7RSRZ9pQbSFBMamI8wuVZS7ZKSBhTBWDPGSaU=",
+   "pom": "sha256-dIGCV/cZF26ofN91AXQkAQTDMGjYCxFDr601C7TeG4E="
   },
-  "org/eclipse/jetty#jetty-io/12.0.18": {
-   "jar": "sha256-JSjDJAsGFf1zXvZ4Je5816L0MOQF/Vfu11Y3fS0HAqc=",
-   "pom": "sha256-rXTNc+C7Vk7631bMUBjMzl3y2zIlU0jmB4P81MGNUXQ="
+  "org/eclipse/jetty#jetty-io/12.0.19": {
+   "jar": "sha256-xs9Rz7QhmIpR0e3tAFzAabzpwqe/YcdNO5d+PFtekpc=",
+   "pom": "sha256-NGjexy5gMl01t5CFPx/CzL9r2/OPVtHxb9vyrERDZCs="
   },
-  "org/eclipse/jetty#jetty-plus/12.0.18": {
-   "jar": "sha256-re2+4lQU1PK3b2QbNGyXmUlOOEsuFPVd+Cc/SPkLa+A=",
-   "pom": "sha256-GkPHKbDvK3tfHrn9y6m032a0D5msXWWE/ZNj1bVxv3Y="
+  "org/eclipse/jetty#jetty-plus/12.0.19": {
+   "jar": "sha256-ZyIb0BlXwbcA6QO/Rz321NsRqkdj4jmFExAnL4cobko=",
+   "pom": "sha256-ddIJYmb+LwY57Omc0xvKzs5bh9WnARCad4RJ+gZ3oOM="
   },
-  "org/eclipse/jetty#jetty-project/12.0.18": {
-   "pom": "sha256-PzY38CDKMWMCrkwGh45p66AbkarZMQ7iKS/H1e5qrYw="
+  "org/eclipse/jetty#jetty-project/12.0.19": {
+   "pom": "sha256-4+ZN8tcwhMyChBtFyR3rZnkI9GIKLliMIvORKGCfxuI="
   },
-  "org/eclipse/jetty#jetty-security/12.0.18": {
-   "jar": "sha256-6YUHv0wnOyKte/VJEAMtCUipuoOFKSYPG5Go1gx2t0k=",
-   "pom": "sha256-XXPWb6k+qBC2WcDsFXiv5cmJHjC+lhqyU57lPuCAPGk="
+  "org/eclipse/jetty#jetty-security/12.0.19": {
+   "jar": "sha256-NxOrBXh4etewjObIEJrL0+ne+Z4F3aD7OqdwEymme+c=",
+   "pom": "sha256-x/lnUYg9Stf9QGpYk6H8U7FXxcKzH2FC9+AbAYH8kPA="
   },
-  "org/eclipse/jetty#jetty-server/12.0.18": {
-   "jar": "sha256-EYyPeE/8v0pp4QGLhx/Tls1OxjH8b3ZP6Vi+sJHlBWg=",
-   "pom": "sha256-YpS+SZdLQx6r+HKJr3pp/W+O3o5UDBBFMnsWfmdabFw="
+  "org/eclipse/jetty#jetty-server/12.0.19": {
+   "jar": "sha256-rXPzXFuYbvpNpQCvhkeyxVbSPiTDZFs3sG/YfQqecXA=",
+   "pom": "sha256-5sj3pEpmUzDh6PYZeIHSJp+6lpLHsBes/t/QQS6vzw4="
   },
-  "org/eclipse/jetty#jetty-session/12.0.18": {
-   "jar": "sha256-tpgAZB8emtwVlA278iZQb0FU9UOlKgNiaOXimPq4X4c=",
-   "pom": "sha256-TKx1ZJX/Gj7G8imAW6Mtg4XxkJBmGuuEWAzLtQmWKu4="
+  "org/eclipse/jetty#jetty-session/12.0.19": {
+   "jar": "sha256-vdYjUPrtOVBhivUPs3kkYrv6qUg24IUEVO5zZU5wulA=",
+   "pom": "sha256-cJT4uwG5bQL+YBcupTCkSxlDOG2n0wz64VtFtF9qAFU="
   },
-  "org/eclipse/jetty#jetty-util/12.0.18": {
-   "jar": "sha256-xMnnQ19/AFp090bZSVLhSOyAM1biDJnm1GpS+Jbh5BM=",
-   "pom": "sha256-oKk+PMa8REc5a5esU0q/zVBaXjzykXeplG6MlV+1ycw="
+  "org/eclipse/jetty#jetty-util/12.0.19": {
+   "jar": "sha256-kBuDmdZHU9jEjWyGV251jPfgLzaCR1XcIjqRCrXLxSU=",
+   "pom": "sha256-+3BLTg7ELNmVEgTn0I+XAqfoxrjn8QESYowyFxRqXW0="
   },
-  "org/eclipse/jetty#jetty-xml/12.0.18": {
-   "jar": "sha256-TCKAUNag4P/yKES6uWB9L5CTw59vrqaN7FMCREirRBw=",
-   "pom": "sha256-xVFoYaKy83hwWpiJTKC8iwVxHUsltPJ74QGMxgeWOz4="
+  "org/eclipse/jetty#jetty-xml/12.0.19": {
+   "jar": "sha256-RlkcGdrC+4aDXIiaU+o2VnmHBq9DE87fb46XHUpRwVk=",
+   "pom": "sha256-h4avshZI+HdQ6fEHHhveo0InUf7200tELXEPA2bjc9E="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.0.18": {
-   "jar": "sha256-bd/ghhR+tkhWDDnMbsLaoqohqXg6UhzCQhRamlsN3js=",
-   "pom": "sha256-3odv/SXW3ht3BxVv+0BVEKP2J+T7mCZ7vTz+K7bD8QI="
+  "org/eclipse/jetty/ee10#jetty-ee10-annotations/12.0.19": {
+   "jar": "sha256-Zzm+FaC5h76dwAC0R1T9+s9BK1dNXMABSiRKHY5zsbw=",
+   "pom": "sha256-973qQnnikSzbcH95oZq5qQhqJPweWwkSmxW5NmM4p8g="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-bom/12.0.18": {
-   "pom": "sha256-sPU4NYiv//iVCgRyxA/4I0oKfP74z1SkwtOuD3iax6M="
+  "org/eclipse/jetty/ee10#jetty-ee10-bom/12.0.19": {
+   "pom": "sha256-kw+WXKp0sfkikTzicqCYbB2Y5iorlqx8WWu87G4VjDM="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.0.18": {
-   "jar": "sha256-IOdLhOf1hHldHfJGAHu/EimzXm4yMbdnhwe1lp6e9VA=",
-   "pom": "sha256-5IFAwkhVHc+lG6FGTKqAOgkxELZa0HXS69XZ5VnJj3E="
+  "org/eclipse/jetty/ee10#jetty-ee10-plus/12.0.19": {
+   "jar": "sha256-/P5aEBlhqXnomrtO4VptypcpI1gXUaCVYu0DRAcrNUA=",
+   "pom": "sha256-PXjHGRPtNmOig27/TKftKJ8JGXaao8A+imh8eWrdxHs="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.0.18": {
-   "jar": "sha256-6qmY/YVNZP4WHIItIfB0WYaVTbXIF657g8OxPpSqPgY=",
-   "pom": "sha256-8OGv7q6bfIHYN5R78W48nEemB9/P5hW0pUTMlY7cSXM="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlet/12.0.19": {
+   "jar": "sha256-unkQYcra4mm6jlFDZu+anv+MSpZDbxgwIOtHYkpZte0=",
+   "pom": "sha256-8nOgRAMEk3coOm+1AtX/XSEHBwkWqI2YEk5IaAw6pKo="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-servlets/12.0.18": {
-   "jar": "sha256-Styu2zpd11xV40WwTEV+JNopMxJWPNCEdO+NWgsBnQ0=",
-   "pom": "sha256-EwdCGE8xfk5rbkA6PlUizGw25oaz4G0f2LPrMiqqzoQ="
+  "org/eclipse/jetty/ee10#jetty-ee10-servlets/12.0.19": {
+   "jar": "sha256-222Xs4NWGa8F/pM/aKzkm0t4FHjoIN7tBeIc8FRsxfQ=",
+   "pom": "sha256-otLijb2I4xW5lJclCXcbffLUboT0czLW0P6J0w15k6Y="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.0.18": {
-   "jar": "sha256-wDEV7bSmgr20nsgkXwrNfs0lgFyvL73VDurDQtVq8lA=",
-   "pom": "sha256-A3Zjd8xsEhRJ5/2Q+3EVkylVp/sw+8lYsod99WkWCjk="
+  "org/eclipse/jetty/ee10#jetty-ee10-webapp/12.0.19": {
+   "jar": "sha256-QHkYikQ4dJJjhhsXcCWVPUKVjOagwXz8yfSbvk6rQ40=",
+   "pom": "sha256-3lpZ+RNfiQra5xsTV27QkA/+coiV00IdjXoQglkpEkc="
   },
-  "org/eclipse/jetty/ee10#jetty-ee10/12.0.18": {
-   "pom": "sha256-R7SD8458sfXw2IMRgShtA5fVxoXEnyT5zwGffbllnYk="
+  "org/eclipse/jetty/ee10#jetty-ee10/12.0.19": {
+   "pom": "sha256-g0v8BRMOoPBy9Yq/2YyKKLu8RYNqPi7bMXAQvFfkm+I="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.0.18": {
-   "jar": "sha256-Oa44yVV/58qqHxvE0XzrI3HCwi4EFC4rag+4hSVsf1E=",
-   "pom": "sha256-H8iMnxBsPw8Dtm1Kmi9/4SOIFbbxAymnuSDl7/jfV3Q="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-client/12.0.19": {
+   "jar": "sha256-p58WPlkLIaxLev9PghLsjCiwmUuPkxy5u9AerRDVcY4=",
+   "pom": "sha256-vaQWeTiryS24eHxbtCPrJnacLWABNEGzz5YW8Z/Rxyo="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.0.18": {
-   "jar": "sha256-IL+cS89DzkD28ieaZ4kakwLE7pWNibMkpnWqjClhqgI=",
-   "pom": "sha256-upUKLD7ayY2ViPISAVUNWSsNufYihYODgE3h6aVGoXk="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-common/12.0.19": {
+   "jar": "sha256-U83Oh1FojaaYQVtl+LAjsXnpoWWi798r6ketXIcDpfY=",
+   "pom": "sha256-TZApD2scgRTBYp23816QHsfp2xDOlqhhb6vmPMcD91I="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.0.18": {
-   "jar": "sha256-opUxgkIkjRa3777/md4s57loryuUAy2zscVlhqx47PQ=",
-   "pom": "sha256-F+x/0DMObuuqnmsPXAYbX36pstF7ViweXx+7xRX8x3Q="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jakarta-server/12.0.19": {
+   "jar": "sha256-lQhibl0gVktsB3Tzxx04dgAl28WyhGpmP4QY/hpMIGs=",
+   "pom": "sha256-z0LX/c7JlnUkaG661J6RdOwt7W+9ttRFNqrkkvUR9E4="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jetty-server/12.0.18": {
-   "jar": "sha256-cguolyzpCLtvM0bnY1M3tzsj8bHJa/7W2L+fTy/NGwI=",
-   "pom": "sha256-NlnjfQULr9NbmrZ/P0IcfN/x4Y6a5y3KdYLrADKT4r8="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-jetty-server/12.0.19": {
+   "jar": "sha256-zuJeEes1iAKOjPkN9abzXuxW2d6M7RKDPfidkopyKHM=",
+   "pom": "sha256-ZBpUuxqv/AR2V3f783H4FvVJ2rluib3hnSRo9nAFyhQ="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.0.18": {
-   "jar": "sha256-wQv9NLQEL96hZ3FSCirHoB4zlLSDMW6DQyyOpsZsf0U=",
-   "pom": "sha256-B+XgbkM/y8xzWT8y3c7vSLUjyshmxI4g95LjeeC8x9k="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket-servlet/12.0.19": {
+   "jar": "sha256-L65cskTTadPUyRjS9RlP1K5G1A0Zv/iIZVYqL/rWpJA=",
+   "pom": "sha256-ixXx0CeX07fT7pEhiRzdGkWsDoP05kY0DUBFjITvVzE="
   },
-  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.0.18": {
-   "pom": "sha256-FJuGgFyTecjCuiXDc2Qt28TrbqPzEMkT+Op3HxxVDKI="
+  "org/eclipse/jetty/ee10/websocket#jetty-ee10-websocket/12.0.19": {
+   "pom": "sha256-URXrdE5JVIr17RavFvv7btUbhs+IWaiDJl9yxYIvpPQ="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.0.18": {
-   "jar": "sha256-1n05bNy2c9YHQvgOQoELkZPdnyruwmknFKzeyn375jQ=",
-   "pom": "sha256-owj8h3nOG6trI7LgVPywCabhziY7giO/feTnjuRqdCo="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-client/12.0.19": {
+   "jar": "sha256-GMJESvNCFCiTu47q0RZqaBnYNnk1zBuEO/GAwkdNt3k=",
+   "pom": "sha256-fXXPUgs0auYizK93IdlEcvlRmbzTbFo9I0mdQzcOW5k="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.0.18": {
-   "jar": "sha256-Qn7CQrxXwCY43RnCyNS/ZuvupSrlitbWqbQBOviLsgE=",
-   "pom": "sha256-uE3iWImyc8RSCPUc57WihEJ8R5jpMA10AkcMRdARIzI="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-common/12.0.19": {
+   "jar": "sha256-ojdRYh81QAAwOTGH2qZJU6SyMjewBXlLqWxBOuQ+cKY=",
+   "pom": "sha256-GnHiA0V1LGVoiJfO65MRgaYa/Hy9FDzgtdsJWxCs7DM="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.0.18": {
-   "jar": "sha256-aYFjpUXiHeDWozDwoIL4HU6WmIcDvqSIGCX8pL0h1vQ=",
-   "pom": "sha256-vHc35FPruSa1wnLw1LnNANoZ15LdfdDzWjrKRbtkO7Q="
+  "org/eclipse/jetty/websocket#jetty-websocket-core-server/12.0.19": {
+   "jar": "sha256-ABfXZ/wTWXGL8yNE/GQwcbrdT0JKgYEFC4+uuyK4Ax4=",
+   "pom": "sha256-L/fpu5obNXSBJ3kytgO6paJ+gbi2ltXScnruZ9Okc7o="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.0.18": {
-   "jar": "sha256-ndwN5HS8wGW1y7RoK7LzoD8hTncmh1LHHwgqJmg0Mco=",
-   "pom": "sha256-VgPHA2ssyUodwAHPJpzAoRa3EP476BHpBUHHGamjEF4="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-api/12.0.19": {
+   "jar": "sha256-zp1dld4KBQb98ZfWYtbkpXYxoqdkxwNmnjq1v9DRSv8=",
+   "pom": "sha256-F9SrNvaQvGFNq055X4aG5kQJ84dt6JaEUkG1+pn9DBs="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.0.18": {
-   "jar": "sha256-Cgtx3a7XK49xxH/jfM7aHrrPquaQIAONEux14nkbFc4=",
-   "pom": "sha256-b8BWGKaXp82u6kYuHzahV6r3TJQsysIaz4YHeKt1caE="
+  "org/eclipse/jetty/websocket#jetty-websocket-jetty-common/12.0.19": {
+   "jar": "sha256-fH6lCUkBpPxFvrPm3h56TnPv/BC0nNzmIeOyEXfQoiw=",
+   "pom": "sha256-gmz3GqQhq9LJ5t3HZ8rBdWknPeUfMPQthdOMzradI2Y="
   },
-  "org/eclipse/jetty/websocket#jetty-websocket/12.0.18": {
-   "pom": "sha256-etesYt8KvkGmxpodrxukOJWJafVLWb/KzTuV7w3gOhg="
-  },
-  "org/glassfish/jaxb#jaxb-bom/4.0.3": {
-   "pom": "sha256-Zg8EhAYlliYXiumpcrA86VFmXDPDM8q0U7EXi40NJBU="
+  "org/eclipse/jetty/websocket#jetty-websocket/12.0.19": {
+   "pom": "sha256-+1xH2AtXWR8RPFBeKzOUlVY4aIJ4S+DVxIITazfTiUw="
   },
   "org/glassfish/jaxb#jaxb-bom/4.0.5": {
    "pom": "sha256-7JfsQtk308iVGXl+RCRvgN4IUIGax6euZ1xEl7cHXDk="
@@ -1829,9 +1781,6 @@
   "org/glassfish/jersey#jersey-bom/3.1.10": {
    "pom": "sha256-KYl09Itfm23mIvJFApLexNuZs5vjJF9WVqbJpEtd67Q="
   },
-  "org/glassfish/jersey#jersey-bom/3.1.2": {
-   "pom": "sha256-WmsvkyguMAlcrhRpCiqrWpxTa1f/MuiQ6giu/4qEwT4="
-  },
   "org/hamcrest#hamcrest/2.2": {
    "jar": "sha256-XmKEaonwXNeM2cGlU/NA0AJFg4DDIEVd0fj8VJeoocE=",
    "pom": "sha256-s2E3N2xLP8923DN+KhvFtpGirBqpZqtdJiCak4EvpX0="
@@ -1845,15 +1794,19 @@
    "module": "sha256-sapyAvw/Z9IgZpA9Ph63BS7hD0cyKhy5JfovRJ8lruM=",
    "pom": "sha256-ZvbmB7MHQOORmJglpa4HamyHepm3jrBUqBRmUKr/cus="
   },
-  "org/hibernate/orm#hibernate-core/6.6.11.Final": {
-   "jar": "sha256-8PjzZCXoGRngEHTEDys3P6huOtweXm7XkrBLZofgdmA=",
-   "pom": "sha256-mTGR3tnzybF+L6SqcV4yx18KE4mie5vssjLqOy9Z3gU="
+  "org/hibernate/orm#hibernate-core/6.6.13.Final": {
+   "jar": "sha256-vV92VTNmBIX3Uz0Xwm1ZjqUELJDb9S5lApGb7DNAYas=",
+   "pom": "sha256-pB+FTJZnR1EhFdkGgDtuVhRYlp1/5TC3ncFGKtzpDFk="
   },
   "org/hibernate/search#hibernate-search-bom/7.1.2.Final": {
    "pom": "sha256-BAbGloTq1BCta0E1tShrtggnsLWiEdXl0T0iM1lATPA="
   },
-  "org/infinispan#infinispan-bom/14.0.12.Final": {
-   "pom": "sha256-morEX54P+bvW3iEsHdCHIrxPrmuhC/vN7zaL8jroDh4="
+  "org/hibernate/validator#hibernate-validator-parent/8.0.2.Final": {
+   "pom": "sha256-4IrtGYZCWE/kJxF/EYP1MEBxrMyRzJFjH/atokeNKoY="
+  },
+  "org/hibernate/validator#hibernate-validator/8.0.2.Final": {
+   "jar": "sha256-LyIkpaGb3PpzVA6f9clxtsQlrYBBWHbzBSWf6HOhWy8=",
+   "pom": "sha256-Gorr9UkAgnTLf81gjEiSLyk/LhK5qQF8J+342CHMOro="
   },
   "org/infinispan#infinispan-bom/15.0.11.Final": {
    "pom": "sha256-l1ZGl2WLzh5IwN06lHdoxhNyMtYVGVhBQhz8Q7GE6Cw="
@@ -1861,17 +1814,30 @@
   "org/infinispan#infinispan-bom/15.0.14.Final": {
    "pom": "sha256-Zf+BVhyv+gTTu4z0zZvKxlo92YG19ayVu/gEYns362E="
   },
-  "org/infinispan#infinispan-build-configuration-parent/14.0.12.Final": {
-   "pom": "sha256-WTir5k+BZwjr5C5mlla+UltuhfxMyAh3OkVqnp6ne6I="
-  },
   "org/infinispan#infinispan-build-configuration-parent/15.0.11.Final": {
    "pom": "sha256-utwbV7pKcUvVQfHty5kdfpBpDLJCNO8kd4ju3eO3jgo="
   },
   "org/infinispan#infinispan-build-configuration-parent/15.0.14.Final": {
    "pom": "sha256-Q164DFInvsRbB1WBQUrJ9Fz5gJ4lY+HIUeWlSTFnTG4="
   },
-  "org/jboss#jboss-parent/39": {
-   "pom": "sha256-BN/wdaAAlLYwYa9AfSgW2c3mZ5WsrjdqBUvf6Lox5mQ="
+  "org/jacoco#org.jacoco.agent/0.8.13": {
+   "jar": "sha256-nbPJ1ddPqHCyYbZKMIJBLhvW4i6fqY9HN7G/+K+cxk0=",
+   "pom": "sha256-auuUf988z1Qlydq41oPWu+MPCSjEWnAuYlWMblXmRLc="
+  },
+  "org/jacoco#org.jacoco.ant/0.8.13": {
+   "jar": "sha256-ZDS4VS/z0OSi+70Tpu+xJODJykU4F8YsA96DkNh//RE=",
+   "pom": "sha256-I4tCPVxuZQ9LQPF1T42iYQDHpzYz5d1RKIxzgHRj744="
+  },
+  "org/jacoco#org.jacoco.build/0.8.13": {
+   "pom": "sha256-mUw64c/KZ2WWj+Pt5PN5mGrrLn61GiAUyqSgnXGo9KM="
+  },
+  "org/jacoco#org.jacoco.core/0.8.13": {
+   "jar": "sha256-UUwj32z9AV19g8EKeS41q2int+gvPWo6RIF2LBMuM6k=",
+   "pom": "sha256-73/2F3zZcB1QXv6C9N1P6l5fcssEesK088qitBbaD08="
+  },
+  "org/jacoco#org.jacoco.report/0.8.13": {
+   "jar": "sha256-gTMoCgqkQ1i+nRNrUjcDQvRVzLlEquB0OCIKd2YleKI=",
+   "pom": "sha256-EBBlOpAAx+qoVqJx+E0HH/Rt6nojdbhKitmiOz5lPOg="
   },
   "org/jboss#jboss-parent/42": {
    "pom": "sha256-5BJ27+NQkFTLpBl7PWNgxR3Ve8ZA3eSM832vqkWgnDs="
@@ -1879,6 +1845,9 @@
   "org/jboss#jboss-parent/43": {
    "pom": "sha256-PDredvuIOs25qKAzVdHfQGb/ucjHjwmyGenA/Co/Qxc="
   },
+  "org/jboss/arquillian#arquillian-bom/1.7.0.Alpha10": {
+   "pom": "sha256-C/LOORlX466CMFpMzc3sBHzDEnr5Tq6Acwc72BnsHh0="
+  },
   "org/jboss/logging#jboss-logging/3.6.1.Final": {
    "jar": "sha256-XgiksJLchbM38JEKdAVx2HIM+lZfq9iAqMr5SmV8pBY=",
    "pom": "sha256-J82Iq45ZRrinqpJkTrNzLjW+KBQ5qwevcfiYRT7nVA0="
@@ -1886,19 +1855,22 @@
   "org/jboss/logging#logging-parent/1.0.3.Final": {
    "pom": "sha256-mXLIlHSc2jVXZiF9Q97XAJse6ybgMBwwkUotslPdaFs="
   },
+  "org/jboss/shrinkwrap#shrinkwrap-bom/1.2.6": {
+   "pom": "sha256-HArIAaoxJb3l6IFrqHijJDJZw5bS845nbihSqcxVADY="
+  },
+  "org/jboss/shrinkwrap/descriptors#shrinkwrap-descriptors-bom/2.0.0": {
+   "pom": "sha256-h46wca0fSwyBVoU2sqOk996FqBSvxbGW2ambXjwKZYM="
+  },
+  "org/jboss/shrinkwrap/resolver#shrinkwrap-resolver-bom/3.1.4": {
+   "pom": "sha256-U9Rd91c4i2k6N0k7dODXqTjFc0wV+CYp1Aop3qnOt08="
+  },
   "org/jetbrains#annotations/24.0.1": {
    "jar": "sha256-YWZtvOfkLmyFtDwE/PuCk6Idy1WzyA6GknDOQsAaazU=",
    "pom": "sha256-mb7eKcAzHBlS7uBL+ZeN5TWpDJfi3v/6XgCTNRcZJbA="
   },
-  "org/jetbrains/kotlin#kotlin-bom/1.8.22": {
-   "pom": "sha256-yNeU63YYiNNDaeZ33o6roLAfnop1bPv/UyFcz6XFjD8="
-  },
   "org/jetbrains/kotlin#kotlin-bom/1.9.25": {
    "pom": "sha256-GZrnpYnroWgYRqlUmmlc87CkLB2SEZpQqDD/Erq7oCM="
   },
-  "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.6.4": {
-   "pom": "sha256-qyYUhV+6ZqqKQlFNvj1aiEMV/+HtY/WTLnEKgAYkXOE="
-  },
   "org/jetbrains/kotlinx#kotlinx-coroutines-bom/1.8.1": {
    "pom": "sha256-Vj5Kop+o/gmm4XRtCltRMI98fe3EaNxaDKgQpIWHcDA="
   },
@@ -1912,6 +1884,11 @@
    "jar": "sha256-AGgw0Hl3EECN5VicGNhkNDwO8aOgxgPJyxOMlDtn2aQ=",
    "pom": "sha256-chKJC3LAuGDgIlhWvnQT5469Ps0+y4Vn3eaqxic9+4k="
   },
+  "org/jspecify#jspecify/1.0.0": {
+   "jar": "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=",
+   "module": "sha256-0wfKd6VOGKwe8artTlu+AUvS9J8p4dL4E+R8J4KDGVs=",
+   "pom": "sha256-zauSmjuVIR9D0gkMXi0N/oRllg43i8MrNYQdqzJEM6Y="
+  },
   "org/junit#junit-bom/5.10.2": {
    "module": "sha256-3iOxFLPkEZqP5usXvtWjhSgWaYus5nBxV51tkn67CAo=",
    "pom": "sha256-Fp3ZBKSw9lIM/+ZYzGIpK/6fPBSpifqSEgckzeQ6mWg="
@@ -1940,6 +1917,10 @@
    "module": "sha256-qaTye+lOmbnVcBYtJGqA9obSd9XTGutUgQR89R2vRuQ=",
    "pom": "sha256-GdS3R7IEgFMltjNFUylvmGViJ3pKwcteWTpeTE9eQRU="
   },
+  "org/junit#junit-bom/5.12.0": {
+   "module": "sha256-v/EC0wjRgUHrv+gdhjsFmaMPe7rK291WmKnUNpL9pi8=",
+   "pom": "sha256-rhFA2ksa+nWxxD/+oO8MreDDR/r1mWO1xJk/RzJwCNQ="
+  },
   "org/junit#junit-bom/5.9.0": {
    "module": "sha256-oFTq9QFrWLvN6GZgREp8DdPiyvhNKhrV/Ey1JZecGbk=",
    "pom": "sha256-2D6H8Wds3kQZHuxc2mkEkjkvJpI7HkmBSMpznf7XUpU="
@@ -1948,10 +1929,6 @@
    "module": "sha256-kCbBZWaQ+hRa117Og2dCEaoSrYkwqRsQfC9c3s4vGxw=",
    "pom": "sha256-sWPBz8j8H9WLRXoA1YbATEbphtdZBOnKVMA6l9ZbSWw="
   },
-  "org/junit#junit-bom/5.9.3": {
-   "module": "sha256-tAH9JZAeWCpSSqU0PEs54ovFbiSWHBBpvytLv87ka5M=",
-   "pom": "sha256-TQMpzZ5y8kIOXKFXJMv+b/puX9KIg2FRYnEZD9w0Ltc="
-  },
   "org/junit/jupiter#junit-jupiter-api/5.11.4": {
    "jar": "sha256-q4PvnlGsRZfVnSa0tYgSEpVQ4vV5pATIr30J9c5bQpM=",
    "module": "sha256-puov77OqWGj9engK4doRYudt2jdgtIAVwqQZ0jcv88s=",
@@ -2007,13 +1984,13 @@
   "org/mockito#mockito-bom/5.14.2": {
    "pom": "sha256-b9MRNhOpcvzRz6u9lpSP3OlDYH7PmpzBl1imA7mmMH4="
   },
-  "org/mockito#mockito-bom/5.3.1": {
-   "pom": "sha256-F8lglCSkwzBWhOTlZS9VQRAyV1wafKPXhZZiEEafJTU="
-  },
   "org/mockito#mockito-core/5.14.2": {
-   "jar": "sha256-IpYUHB4fLhrjXAjTapq0Vj7NZuA1M/6CYwp2TnqkkYI=",
    "pom": "sha256-Y45Wpo9JaHm8ig9Tz735xMw5pFtuQ4ozOl6oPAnunP0="
   },
+  "org/mockito#mockito-core/5.17.0": {
+   "jar": "sha256-3/Wa2MYbAm74bMET+U8jAesGyq+B3sMMeKlqGmVZXF4=",
+   "pom": "sha256-0BzBTnZhxjBHlApC9Qc9Sg7L4qDqXS6jQgS0zAgeFqU="
+  },
   "org/mockito#mockito-inline/5.2.0": {
    "jar": "sha256-7lLhwpmmMhhPuidKk3CZPgkUBCn15RbmxVcP1ldLKX8=",
    "pom": "sha256-cG00cOVtMaO1YwaY0Qeb79uYMUWwGE5LorhNo4eo9oQ="
@@ -2059,32 +2036,44 @@
   "org/ow2/asm#asm-bom/9.7.1": {
    "pom": "sha256-qNMCypF0b46grZBx9i/zoNq9Ov5h2hTMgMHIdc9hi0I="
   },
+  "org/ow2/asm#asm-bom/9.8": {
+   "pom": "sha256-DaHcsibmzf2ttNrFkZFruRe1c3RnTZG9LxMAMTe0FSA="
+  },
   "org/ow2/asm#asm-commons/9.7.1": {
    "jar": "sha256-mlebVNKSrZvhcdQxP9RznGNVksK1rDpFm70QSc3exqA=",
    "pom": "sha256-C/HTHaDJ+djtwvJ9u/279z8acVtyzS+ijz8ZWZTXStE="
   },
+  "org/ow2/asm#asm-commons/9.8": {
+   "jar": "sha256-MwGhwctMWfzFKSZI2sHXxa7UwPBn376IhzuM3+d0BPQ=",
+   "pom": "sha256-95PnjwH3A3F9CUcuVs3yEv4piXDIguIRbo5Un7bRQMI="
+  },
   "org/ow2/asm#asm-tree/9.7.1": {
    "jar": "sha256-mSmIH1nra4QOhtVFcMd7Wc5yHRBObf16QJeJkcLTtB8=",
    "pom": "sha256-E7kF9l5/1DynZ09Azao3Z5ukhYxsnZ+48Xp6/ZuqvJ4="
   },
+  "org/ow2/asm#asm-tree/9.8": {
+   "jar": "sha256-FLeIDLfIXu0QHicQQy/D/7gydVMqaolNxMQJXUmtWfE=",
+   "pom": "sha256-cUnn+qDhkSlvh5ru2SCciULTmPBpjSzKGpxijy4qj3c="
+  },
   "org/ow2/asm#asm/9.7.1": {
    "jar": "sha256-jK3UOsXrbQneBfrsyji5F6BAu5E5x+3rTMgcdAtxMoE=",
    "pom": "sha256-cimwOzCnPukQCActnkVppR2FR/roxQ9SeEGu9MGwuqg="
   },
+  "org/ow2/asm#asm/9.8": {
+   "jar": "sha256-h26raoPa7K1cpn65/KuwY8l7WuuM8fynqYns3hdSIFE=",
+   "pom": "sha256-wTZ8O7OD12Gef3l+ON91E4hfLu8ErntZCPaCImV7W6o="
+  },
   "org/postgresql#postgresql/42.7.5": {
    "jar": "sha256-aQILO9IJhFQ+gXOT8ubAGokO8uN6d90R1thQgYHQeas=",
    "pom": "sha256-FB6pP8GF3rFdKPz+P+qAivQBic9pEtaPMW6GjXzq/kg="
   },
-  "org/projectlombok#lombok/1.18.36": {
-   "jar": "sha256-c7awW2otNltwC6sI0w+U3p0zZJC8Cszlthgf70jL8Y4=",
-   "pom": "sha256-iaIdJYdshWLBShDxsh77/M6dU7BYaGuChf6iJ2xTKQ4="
+  "org/projectlombok#lombok/1.18.38": {
+   "jar": "sha256-Hh5CfDb/Y8RP0w7yktnnc+oxVEYKtiZdP+1+b1vFD7k=",
+   "pom": "sha256-gWXuhymafa8GmnyYG3u4YENCE7mvyqurC0abO6v0jm0="
   },
   "org/seleniumhq/selenium#selenium-bom/4.25.0": {
    "pom": "sha256-WWonHEIBciy0qtEP9MnOu2+J/AixL2vjSxwMFz+R+m8="
   },
-  "org/seleniumhq/selenium#selenium-bom/4.8.3": {
-   "pom": "sha256-VjKTeC4Y0PLA1r3M6+vjQUjw7LuSuBjbCLhAXtOuCB4="
-  },
   "org/skyscreamer#jsonassert/1.5.3": {
    "jar": "sha256-cZCVwH1CA5YTINpZNEHYs7ZDwY6x2Bqpjqkzu36zUbo=",
    "pom": "sha256-xqiAc3trPIon2aBcYEhTanpwuzUMuR3OIza2cQorpig="
@@ -2113,50 +2102,55 @@
   "org/sonatype/oss#oss-parent/9": {
    "pom": "sha256-+0AmX5glSCEv+C42LllzKyGH7G8NgBgohcFO8fmCgno="
   },
-  "org/springdoc#springdoc-openapi-starter-common/2.2.0": {
-   "jar": "sha256-zEr8QIcXzwP6tvVFrZZ1eDy6+D18h04LrnLLWPh2OG8=",
-   "pom": "sha256-ispBYN10vlujiirctgHGPFZ/ezLy1oY9/d2hkAX1yu0="
+  "org/springdoc#springdoc-openapi-starter-common/2.8.8": {
+   "jar": "sha256-1hoKqKBCy1pugrWXy0Kt5/gpQ1BSuW3Ks86w7unXjvY=",
+   "pom": "sha256-Roplh09HFBcVRLfUBKUYX+rIgOlis6x5iKWAUkPKXUY="
+  },
+  "org/springdoc#springdoc-openapi-starter-webmvc-api/2.8.8": {
+   "jar": "sha256-HB1c8/n0BZe5LJxhWLcKGH7Bn5B4fytLXMZzqojdbuA=",
+   "pom": "sha256-tQJvlidK4lkkR8fGpHAdrDxojWwunrVPQVttWDftAwk="
   },
-  "org/springdoc#springdoc-openapi-starter-webmvc-api/2.2.0": {
-   "jar": "sha256-0LKlyYo07K2f0Mwo2mz5sH37yHeOJlMZAF0sSvI2+jI=",
-   "pom": "sha256-ZPUNQT5EKWrYbXRpe2WRlpLRoZ8kuR5yqDA25VQXKqo="
+  "org/springdoc#springdoc-openapi-starter-webmvc-ui/2.8.8": {
+   "jar": "sha256-yV5d/9HLDEanOhaKXzpNxYxwD0avgPrrw2WjWj/2rak=",
+   "pom": "sha256-iLo+WReLVXaDPCpt/XZNW43HBahiXoQwWU7AnCLchxw="
   },
-  "org/springdoc#springdoc-openapi-starter-webmvc-ui/2.2.0": {
-   "jar": "sha256-2+lkQpxHn/vJKynrfLO8cRNuGzShifnOk0pxX2Uje9g=",
-   "pom": "sha256-Cv9w4vNuOl5Zgq2nnSbUxIiN4Umoiqya9fVdJ9ukizo="
+  "org/springdoc#springdoc-openapi/2.8.8": {
+   "pom": "sha256-blFe2YX6GlNIY1v2U5ju+DoulRzS0qqJmsoPL0cp60M="
   },
-  "org/springdoc#springdoc-openapi/2.2.0": {
-   "pom": "sha256-Los3sS+E+doEZrqeLfbA2nneG1cyCSPFNW/oXbE0d2w="
+  "org/springframework#spring-aop/6.2.6": {
+   "jar": "sha256-AoTRVciHiRY2cMhQKqTyZTfLIBEpGs+FDNvxf0m+xQg=",
+   "module": "sha256-nYelsI8z/XKXoUy5uFAXZIkLnzgfZ4mfRzEHkiu3DjU=",
+   "pom": "sha256-Vt7M8p64xvH8pkI5oOemRxkkJde/nOMreHHl+EpQp4I="
   },
-  "org/springframework#spring-aop/6.2.5": {
-   "jar": "sha256-395Y5bJ34S5GTV8NfWDEnOEMltqUqjKhlqhxFGevfdg=",
-   "module": "sha256-f6Dxb2n+7LNO34y3IH1gjPpX915HPteyldfPup6/pzE=",
-   "pom": "sha256-gztBWu9TrsbeBwyLPxbR2Oe5s05u3iITZqkgUeDr464="
+  "org/springframework#spring-aspects/6.2.6": {
+   "jar": "sha256-ALFuK1Aa9mHf8g6/VZ5ZWEE9WENVUf84/Ou6Wtv0yeY=",
+   "module": "sha256-vAs56alu3EWPnnDfwx9MA65hZDCXNzoNbOHjmPLxEQw=",
+   "pom": "sha256-MYyyy8N6qAzdlIZd/zbx6dwigbaoh0oaS+w3jcNVCmU="
   },
-  "org/springframework#spring-aspects/6.2.5": {
-   "jar": "sha256-T472n/xMs9ZRWWoA9Tsp3IE+QOdVI+1SE1R+ILR9jY0=",
-   "module": "sha256-m2Mfr9pqsDBYvRgWKNuqmpCmdoPr/XG8VR7QiuO8A0c=",
-   "pom": "sha256-/f3/3OATylEIH3FHjCJL5MV3Sp9xaAhFtxGi0ngb4io="
+  "org/springframework#spring-beans/6.2.6": {
+   "jar": "sha256-cj6OaHCf98h1nOrbpt9Hc756Rt7kOHRaSoXQAZ6KA7I=",
+   "module": "sha256-ZG1QmamO9qx4SMG85d/NR5LWgEKf4oS9iERG70WxWeg=",
+   "pom": "sha256-2lmNjVTTgVLzE2rP1STpkz3wxEFG+gH3nWgf1Og2Lh4="
   },
-  "org/springframework#spring-beans/6.2.5": {
-   "jar": "sha256-Y/f/ZKchh9ccQC+Md8X+a6nTjgNGXk+aYBw1IiZQUdQ=",
-   "module": "sha256-5F34QHwHIM870oc5E3wmxlPAUrg+TIenuT93XsVACbM=",
-   "pom": "sha256-ljzIyX+2b5jjYtGyMAfO/yy5ptvQcm7LWMNyS5YsxJE="
+  "org/springframework#spring-context-support/6.2.6": {
+   "jar": "sha256-T+tKHPs6GEvPXxmeIJk13plEsYto0MD0PmBqrJ3lH78=",
+   "module": "sha256-t5AQSQ5WbJxMjWA3KirzapN8kC29/ff0+vBTnQ3G+2Y=",
+   "pom": "sha256-C//XeRgUpDMybyw6E+MdaGpgcOWgo7Pa8y/jHB1cW5o="
   },
-  "org/springframework#spring-context/6.2.5": {
-   "jar": "sha256-IZQeDJ8jMQx4QD81piSyfzoTAfHM9d4lDXR4lW57q1E=",
-   "module": "sha256-XMaESKC/guHdXkrE+UwDutYJCsjV78j405IIwZT+H+k=",
-   "pom": "sha256-E2zENI5nYWgl3gvzfj/nSx4fGaisOd8Pqs4p8ZK0syM="
+  "org/springframework#spring-context/6.2.6": {
+   "jar": "sha256-wLFq6mk7a45TUMPzrb7SG4jZ6E7A2Ls63qVXXppRX/s=",
+   "module": "sha256-sXjq2/g0srdqhEZ/Ed0xlNA/CZtvgQD4YVfhftQXB+E=",
+   "pom": "sha256-LY4tFF+RzdG+3COzDsr9amsttgrmGkE1YM07ANefCGc="
   },
-  "org/springframework#spring-core/6.2.5": {
-   "jar": "sha256-TO4Czy0CJ8Hxv7l8Ltwp06+DuTyD0Is45Zh8P6D+Tx4=",
-   "module": "sha256-L8IU0itA9AB9/adE+FHn755yjRgoYFfw9ZTrlUvIriA=",
-   "pom": "sha256-K2lVoWZQfbOAVQK84ifbJ4+s37ynyqM6cThHhw4B8oI="
+  "org/springframework#spring-core/6.2.6": {
+   "jar": "sha256-d2KPuou40Fm+D7NVqXFv77gItcfZ7ZxXSkomQUBAQ1I=",
+   "module": "sha256-EsBGMpbwEoFrgvTpOXqkdHrj3g6KE6ksNGLARgwd3Jc=",
+   "pom": "sha256-8Au6GX8JRAUsuQARNpJBaibtMMMUNkbqXJujXkNCcBw="
   },
-  "org/springframework#spring-expression/6.2.5": {
-   "jar": "sha256-7HbEHU5Fd5tIrhACAyKzLssuL08tkwsNk4RKREkNdsU=",
-   "module": "sha256-TE8PHZ7MMmFpCaLKjP5X7wl7KWospGVbaSvca7jiWqQ=",
-   "pom": "sha256-XEmjLJcqg+VTBOnDV+EWgF6yFkavvHoXSEAgRXPLpmM="
+  "org/springframework#spring-expression/6.2.6": {
+   "jar": "sha256-/fNVgWviFHTt96hT7Apux/xcnKvLW8ROmzr7F6dOXzM=",
+   "module": "sha256-jY930XK2pOfVg3qd3QH9uBMAg0+zeVjqRzZGKdCHK98=",
+   "pom": "sha256-qEYrMZ1BNVXAQbCnfeNhG5bdKa/nVKXrvveoLF8xK58="
   },
   "org/springframework#spring-framework-bom/5.3.25": {
    "module": "sha256-bPPIDzsrxVO0LptyC/9x/bBxUmy4kMVwkz2deAd2JQ4=",
@@ -2170,214 +2164,212 @@
    "module": "sha256-+ItA4qUDM7QLQvGB7uJyt17HXdhmbLFFvZCxW5fhg+M=",
    "pom": "sha256-9tSBCT51dny6Gsfh2zj49pLL4+OHRGkzcada6yHGFIs="
   },
-  "org/springframework#spring-framework-bom/6.0.11": {
-   "module": "sha256-CV5xI53YkWkSRMjWvm19o05nC2UYaUeexdJBXZmrYZI=",
-   "pom": "sha256-SK3yYlH1WiPKJZbVBuBZEdmnZ3fm0CxSgMGhd4wUMGc="
-  },
   "org/springframework#spring-framework-bom/6.2.0": {
    "module": "sha256-8KnavGjttkVgoh3q0GDDB1D8qckDYQYgonMZs4oewCA=",
    "pom": "sha256-c9YvN2lzSpSUY+hXhSoVS6qroJ0Mdm40QQZs/q46fsQ="
   },
-  "org/springframework#spring-framework-bom/6.2.4": {
-   "module": "sha256-AsGZBljD+XSn/kaO10kF5mAnMW2xP0LfAtkPvLd6Qbg=",
-   "pom": "sha256-4FloFPbXFJP9SFVPOqTQ5XG0SWOWs61IfsLljw7saUA="
-  },
-  "org/springframework#spring-framework-bom/6.2.5": {
-   "module": "sha256-cGjuMW7K/Caddl57c+LX/cK2kvwtPMeB2uiPspDF2OY=",
-   "pom": "sha256-fyh8p+xN0cZuM13PyktIXJILcYVK2VTadN7UInPyW2s="
-  },
-  "org/springframework#spring-jcl/6.2.5": {
-   "jar": "sha256-T5ORX6sQwU3zuQBUz9XRwBop3vWbbiXA8z2erE/+wHk=",
-   "module": "sha256-XmoAS9bTzk9i7in2ByXOmGmn9q3uqHiA6oGj/CPCPRI=",
-   "pom": "sha256-8t98qvowo7Ku34ViqGh0RsJUMviNNvGwt3+keA7nxr0="
-  },
-  "org/springframework#spring-jdbc/6.2.5": {
-   "jar": "sha256-ImiwovsId/R2d/bqZ/KD2XK5WR9M0o1jcZo9+6vNCi0=",
-   "module": "sha256-K4G/JP/SmxlnnDJ8o+A5YpO6eHzYcmrDINxH/hkuqSY=",
-   "pom": "sha256-7sBqbI/Klbvud5iWqhquoDj5UbLHCBw3X2BiCh5YksM="
-  },
-  "org/springframework#spring-orm/6.2.5": {
-   "jar": "sha256-CMVMIusCIhhOBvvq1qjCBwmpsflNYYJYJF/gHvtgJEs=",
-   "module": "sha256-brvzlRbCRfEqMBqxIdPYhbxwRsrhwqRGM2jdUclxeQI=",
-   "pom": "sha256-6u3ZSb3Fmcz0Pl51Ud4YQtL1zy4ioHKLmYpqkVf8f74="
-  },
-  "org/springframework#spring-test/6.2.5": {
-   "jar": "sha256-VYVYYpbPl3jY0CeXG1KXRlYeDZspU9AJVrJ6H1sfDX4=",
-   "module": "sha256-K0bkH/tj15DGnUfq/EX/SPa+nQIuyTHIHJJP18bB7uM=",
-   "pom": "sha256-8VFyp2/mWduThqY9IJaa/zeeYpjtx/IC/DaJ+Np8paU="
-  },
-  "org/springframework#spring-tx/6.2.5": {
-   "jar": "sha256-oPxPJ14Ezxsx3ei1NI4Q7QM3LNc0xuPRTghjJjeUqeA=",
-   "module": "sha256-EgVuBdYr9YBe8u2K1iMDs+92xorwqGYpju0nvmZH7+A=",
-   "pom": "sha256-QIUxUoXgMOOw/bQaghZnhxxwyZiOaP1BrUre6nt16uA="
-  },
-  "org/springframework#spring-web/6.2.5": {
-   "jar": "sha256-hfDBrK8DOl96vcrzSPHdLOvh93aH7nfwXoy2a/vG/s8=",
-   "module": "sha256-yEX4BsUU3Z2Kjc1bq0+1fTi6IaAB7m1vfjDwsszJ7Zo=",
-   "pom": "sha256-QJ3SB/YroB93ofMB8PpbendWZU2lcrXpPXw4qoqDIik="
-  },
-  "org/springframework#spring-webmvc/6.2.5": {
-   "jar": "sha256-uNKBrt8enL9zuyxs9y0+r4Efkpiy3FAX6cQLPLkoS0Y=",
-   "module": "sha256-pvMa5KRyE+iNlZnYvLdMYL9oAvbXurMsbi74oXJmHCA=",
-   "pom": "sha256-32UTRYMZFI7c/ZkZiXoc0l7EUD/XcRTqe3ac3QEf0nU="
-  },
-  "org/springframework/amqp#spring-amqp-bom/3.0.6": {
-   "pom": "sha256-sch8n8omH3LZPz+tDWBfn6FQECv1fU6eT9Ga0ltYvB4="
-  },
-  "org/springframework/amqp#spring-amqp-bom/3.2.4": {
-   "module": "sha256-6GajudWTyzW9is6za3K6oNenSrtg/izG5fkN0nqmgGs=",
-   "pom": "sha256-16+mzir5n+3pJ+EyyGq3N9gTZKDwyzHF3sAFLx6UsKI="
-  },
-  "org/springframework/batch#spring-batch-bom/5.0.2": {
-   "pom": "sha256-aDpeNRsQ0aR8gkN/CtTnhmTUICWhpXBtaPpDhCHt1uw="
+  "org/springframework#spring-framework-bom/6.2.6": {
+   "module": "sha256-Jn2C9ozgsPmgTvw6laORJ0u8UosqVJ2+m9AExjTwa2A=",
+   "pom": "sha256-kMAgfqwMHP6EJr+gdzjROnv9xBy9sf+wyYzP7RnEn84="
+  },
+  "org/springframework#spring-jcl/6.2.6": {
+   "jar": "sha256-0XNXrA0/CNibeABNZr0t34oI1Ej/8mmBuvMk55GoU5I=",
+   "module": "sha256-Y+dV4bYsm+Tlb72iR9r4A9xZnCVX0f8EKHO+DJohR6I=",
+   "pom": "sha256-t7p5PSCaef8RU2+h2kBVBHU6vZT/rJRy2R+0lAiv66s="
+  },
+  "org/springframework#spring-jdbc/6.2.6": {
+   "module": "sha256-rP3SmNfJEz5KNxfjG8Vu2LpoWtAJ2r4xNh6vrcpWLbw=",
+   "pom": "sha256-0l4CigQ0mD/Nxwge+UkfKk1ZCXxSOwDx9CLRdfW+mt4="
+  },
+  "org/springframework#spring-jdbc/6.2.7": {
+   "jar": "sha256-yqxRF8AKVsArN/yzAPXgIG8rd6LPznnIhx6mZMLPWUo=",
+   "module": "sha256-mToXDQZIGR75ixWe6K5Omyr7BSbzjT2c0Wo00LJP0qM=",
+   "pom": "sha256-ihj2+Az2Wzkw3dYhnjoZc7WAxfO1rsSuBC7+oaJhIHk="
+  },
+  "org/springframework#spring-orm/6.2.6": {
+   "jar": "sha256-YFFJi2F2Po4cRJt9tUBDPy268VK/XtR6kPB65d9x5vc=",
+   "module": "sha256-LZIVP5wvbWrBYPPPnfsZoNgCZql1YQLVjM4M+J2RB0w=",
+   "pom": "sha256-E4+xlYD3nZUnMpYls6eujoy5LVAPji0DHG87mcI16v4="
+  },
+  "org/springframework#spring-test/6.2.6": {
+   "jar": "sha256-u+uIBphdyhaJLmlEW55SfBUl7VqbZsOY2rl4/1QCyaU=",
+   "module": "sha256-Ihxh78H51GU6QNuM9eotXDzv2bIlF7MFnLJKlMMIHAk=",
+   "pom": "sha256-G9qkptxIhvvmjxubmVHL1KSLWMgOeed1MJ+lEahFS6E="
+  },
+  "org/springframework#spring-tx/6.2.6": {
+   "jar": "sha256-mMi1mi9ZtXXhZldzFtbQYIxj1ZWSxQJSj/aFPvY53+0=",
+   "module": "sha256-dEKK3F5aRz1GwpZKMuel4Pqudj7VS7lR/s2qgoH27VA=",
+   "pom": "sha256-b3gFFVmg91AdOgrBWHwslcfsGbyRaA9vJCDVZq5iSM4="
+  },
+  "org/springframework#spring-web/6.2.6": {
+   "jar": "sha256-g0GuRIgP5BfRvJhW0Ba7GCaXazCSqKq32fJCr2CltwI=",
+   "module": "sha256-HzxUl6NQ5QcBPKOKiVDP8yG4lb4c/a4rqcHy851g5sc=",
+   "pom": "sha256-ogIJkFy3wQ4wM6eJYVYkhQQ0D6WhoW1aS7arkLmVu28="
+  },
+  "org/springframework#spring-webmvc/6.2.6": {
+   "module": "sha256-mtxLQ+aQXghg7OB/K8gQRyu1pudULyXArZt7anNMpCM=",
+   "pom": "sha256-Hd9xGoscjVCQuyUSl+kswkXV0vb3Pbi4zqLr1gzCgCI="
+  },
+  "org/springframework#spring-webmvc/6.2.7": {
+   "jar": "sha256-UMgBdo5J/EjI6S4tlKgDryCeofXjEmvY1zcLXFm55xo=",
+   "module": "sha256-2+6Y+/e7QWK+6xOOjfKUtVeuDVU/1WFKgm0+YCSHTws=",
+   "pom": "sha256-YWQ2iJhLpa+LY4L7EYW9fjm+zEZ5Bwto2Gqk1uS3dqI="
+  },
+  "org/springframework/amqp#spring-amqp-bom/3.2.5": {
+   "module": "sha256-L+YuO5sm66R7/4yjIwTfwCf15Gtnn3mrXgu5HhnY8Yg=",
+   "pom": "sha256-BGTRVbnvEgFUAEEC2/tuYXPfdf0md8db8NESNUU+Nqk="
   },
   "org/springframework/batch#spring-batch-bom/5.2.2": {
    "pom": "sha256-SJs2UNjohLCPgk5pY7T9M/GIrgTewdAIIP4Ap939nsE="
   },
-  "org/springframework/boot#spring-boot-actuator-autoconfigure/3.4.4": {
-   "jar": "sha256-vtL6GJeJuV1RHOGDjf+cBBo0yT2sb5A8OoaVnbAzt6w=",
-   "module": "sha256-/cS/xtYp8OhC0TTdpxBeo+A0pzCGtDMdbWTQl6DBJIY=",
-   "pom": "sha256-KWiDSGfOQEdgqdAFG2kdJhgr8qDzmntixSy5E1bQ15Y="
-  },
-  "org/springframework/boot#spring-boot-actuator/3.4.4": {
-   "jar": "sha256-lMHGya+W1NLKSvVbgMd4uXUPzGOjeIk/WHMSKzucDfw=",
-   "module": "sha256-Zj8ORbOC7Bem+WXDUoaiwZ4DPhWrTXCqdyCtsrzpbV8=",
-   "pom": "sha256-mQ3SrTASowMCG0NkWxC+1yg/nSO8J8AsMgyopr+psaw="
-  },
-  "org/springframework/boot#spring-boot-autoconfigure/3.4.4": {
-   "jar": "sha256-BKO098Tgqzn7i03XeiCS7VwDaWETPSeAYK8URV3FXTk=",
-   "module": "sha256-IcDgeQGfH0VlygVqmP8m+abKJ2BqHV1u6ky6IlU/d20=",
-   "pom": "sha256-AdJdJ6o3eAfpMWPgjZcIQKwN9gBDTUgwb78pbrVWLf4="
-  },
-  "org/springframework/boot#spring-boot-dependencies/3.1.2": {
-   "pom": "sha256-DIaB6QfO2iWOWU6lt8/aByuKxHDamKrAGEqO62lQV9o="
-  },
-  "org/springframework/boot#spring-boot-dependencies/3.4.4": {
-   "pom": "sha256-6ptKw3zUDVMf33fO3yIIrSrmhN5FQ4kfDDJyCYFp4Bo="
-  },
-  "org/springframework/boot#spring-boot-devtools/3.4.4": {
-   "jar": "sha256-o73D3co6U8KwF5c3bqvbcYrT+5qzAboEI9OG/5X8ARU=",
-   "module": "sha256-+w/feE+rwolwt/jHnNN66tVSqAbqzKps/cqcZZlL3ro=",
-   "pom": "sha256-Q+9kcSYqi1KE64ZYMAslgujy6bVO+J37LeIUdGmvWnQ="
-  },
-  "org/springframework/boot#spring-boot-starter-actuator/3.4.4": {
-   "jar": "sha256-c4501nr76yKerWHT4jNHfum0XwB3iQeaWv1/g5ukF88=",
-   "module": "sha256-hCSxu+We4S+wKH8fohf4CYYXS8Fj84SzyCDMc/XwGq0=",
-   "pom": "sha256-myBG2TnIK/cH2rpzNkY1OW2mPnc5X4nlxEpzeWD+MsI="
-  },
-  "org/springframework/boot#spring-boot-starter-data-jpa/3.4.4": {
-   "jar": "sha256-skBAVJ48JRWWGJTeUaL9Kqw//DGSmDDnDkNAvpv2Tbw=",
-   "module": "sha256-H/DOoNICiZXVNUcAjougxyTr/WUK1omOfFaoXnR5TyE=",
-   "pom": "sha256-OOG9qSGt+LtW8TVAknHeoaQQCG5izZx6QyFefAVKW/E="
-  },
-  "org/springframework/boot#spring-boot-starter-jdbc/3.4.4": {
-   "jar": "sha256-Fwq7oCy0t9W72pZYctVNWH7B+nzQSUM3umopRAt0Tlg=",
-   "module": "sha256-KwQs8INnguLfp81ejxhYSN/4B6YlKpMn+Y3nDecfDi4=",
-   "pom": "sha256-NP45Tc7DfcNS22b/m9hu3n1zyyzKOprB7umwWJpKCJs="
-  },
-  "org/springframework/boot#spring-boot-starter-jetty/3.4.4": {
-   "jar": "sha256-iZahtQOPlQUlFf4zDmdpwPS95N6LhNSzpAOXcv8TT6I=",
-   "module": "sha256-hIf1ZE7PjN+OuT6vsJ66eqy71qLZFpxb/VFK4GHRBrc=",
-   "pom": "sha256-XZqnFLOmdOrZ+a9Kyv12/soP0r3bjsEfyMswA3Cl/BM="
-  },
-  "org/springframework/boot#spring-boot-starter-json/3.4.4": {
-   "jar": "sha256-yS3db30QmlFzkaWcDZ1PAlbVxbqNtdGvRxDgyhf98sI=",
-   "module": "sha256-Zuu/iZ4e4fy0k8FPBuUvlri8ukkyvegnCcXuSpupR/g=",
-   "pom": "sha256-FtGm0ENM4DCz0BmII1NlzhBrOTCgt6bOhckzZcL68Tk="
-  },
-  "org/springframework/boot#spring-boot-starter-logging/3.4.4": {
-   "jar": "sha256-H80SNqOLXuvDV1J8BYBwZpJyt7YMg5T4h9uIK0tHokA=",
-   "module": "sha256-nppuvQXs+pb6EM8UamLBDQxUP6mvwC3ii7VAwp6prj0=",
-   "pom": "sha256-4GxccC+sEHw2beJEAQEwyGogewHcLXnNi0b96ngYIok="
-  },
-  "org/springframework/boot#spring-boot-starter-oauth2-client/3.4.4": {
-   "jar": "sha256-vCtxAsJkixgBiBPA/5p24DyIUTv+u/fgvQeHfgpn6Ik=",
-   "module": "sha256-BGYau4OFMgpJTF2H8vyw79qWCXfyAeYE3/KBKzu37mU=",
-   "pom": "sha256-0h5c9iowmm0mkIlbRTh8gEAxBOGaIXDRSWhMWQy4hPg="
-  },
-  "org/springframework/boot#spring-boot-starter-parent/3.1.2": {
-   "pom": "sha256-TB9NCfr9cgJEhZCDvfx7VytHF22Bil965q1m0ZOODO4="
-  },
-  "org/springframework/boot#spring-boot-starter-security/3.4.4": {
-   "jar": "sha256-eWRSwgqaC0btch1vMv012vhAdOjjRc7IMYrRIX0I5/E=",
-   "module": "sha256-CC3hd2cjAqqwSgqbeIue3kmFYlETplmC7jJBaEtcVzk=",
-   "pom": "sha256-w9zMpiZeWDAbC07uiSG/IM49etts8svVlA8Zs4k02MQ="
-  },
-  "org/springframework/boot#spring-boot-starter-test/3.4.4": {
-   "jar": "sha256-7z4g9cxwRspOefXHVv9qKz0QSs1D+s8+fP7+x6FejAg=",
-   "module": "sha256-WWkQeS6C2rHBnOT9iAzbIt74WZQGYSxNAYKHyMDf5sk=",
-   "pom": "sha256-Mh7cErHbGEV2excLV1Oj/iOl+Ld9HS89vagkAO4omis="
-  },
-  "org/springframework/boot#spring-boot-starter-thymeleaf/3.4.4": {
-   "jar": "sha256-y2zT/kOStQv1jsisILEDu/FaP8wf2kiR+ymOJpuowe4=",
-   "module": "sha256-MUOlQxu7uudG4qOEeB+gWO2/UJpEpwswkWB4ax719pk=",
-   "pom": "sha256-viYp+eY8MexI2bzbqgP/mDwKKejLk4U94jNgKjwKaik="
-  },
-  "org/springframework/boot#spring-boot-starter-tomcat/3.4.4": {
-   "module": "sha256-MoqFXUkkPdJtdm8llVGWcs8tLm1AErxMqL4ztw2qYho=",
-   "pom": "sha256-i+/NL8lM5FoAgBio/O8HCaJ3IOQdQEnj2iv8cTM/iO4="
-  },
-  "org/springframework/boot#spring-boot-starter-web/3.4.4": {
-   "jar": "sha256-xii40NfIMMfqO8EllQ4RMyt843eevW1lXxg+RW/+RIE=",
-   "module": "sha256-brhwwPlZ2AOxm09SSvEMqazIlKbl804kkVL52DGQI/M=",
-   "pom": "sha256-kNNNh039JtkHpq7L6ohn6aCmEaqXjTlaij9W1GKzVDg="
-  },
-  "org/springframework/boot#spring-boot-starter/3.4.4": {
-   "jar": "sha256-L83AA3/RwKzrtLHvcAgYyX2EV/q8bVvrw4ePWEwccn8=",
-   "module": "sha256-6+eaKOIivSRmYBaa5xJmstSO3hYfdvpHKxvI+bjBey0=",
-   "pom": "sha256-MZ6iobSR8Tk8UQZVmfLjZ1HK+0+QD7MaveDHaLw7p4s="
-  },
-  "org/springframework/boot#spring-boot-test-autoconfigure/3.4.4": {
-   "jar": "sha256-iWJsqo7ffUfeWotpiMILiav01zoEZA1A+6OtlEOZETo=",
-   "module": "sha256-TYIZZ+u5QVZO9cyXgnb/bGQIFi67EsENhGNx4ewFbBE=",
-   "pom": "sha256-G4xBG/jarW2I41axYCf9kx59t/PD8gmSwr/Z2IDjeSU="
-  },
-  "org/springframework/boot#spring-boot-test/3.4.4": {
-   "jar": "sha256-vGlYSIYAXFYH2JEg+6N1C8aJOWwSWGtrkX4hvVu5KxU=",
-   "module": "sha256-SZekaJmYRLS7D4twxt5Pqz/6fRznI8Jz26D94PDUiYY=",
-   "pom": "sha256-/ivGB4/3vjc3xCBFFl0i8bDZ8p8ksiA2df6aZyE64ds="
-  },
-  "org/springframework/boot#spring-boot/3.4.4": {
-   "jar": "sha256-8TTULRnB9wdAjizmrOjViHqefD5Qo1GnWtqAr7vW7K8=",
-   "module": "sha256-lGUna66QcisNzKFdPXIvC86w5UBRYMoTriVyjzoPX3s=",
-   "pom": "sha256-89A19FDWaGe58oqGQzMhiMzioFWXnb0ACASiQ3ySCfs="
-  },
-  "org/springframework/data#spring-data-bom/2023.0.2": {
-   "pom": "sha256-r5JYFO1beGWJH9CGEGBVcLS7hFCi9Rv55bhjXNNoHgQ="
-  },
-  "org/springframework/data#spring-data-bom/2024.1.4": {
-   "pom": "sha256-sBmDPBXeOQFuZm5MHIyqQfHmbEAv2Op0k8e+e6PPuT8="
-  },
-  "org/springframework/data#spring-data-commons/3.4.4": {
-   "jar": "sha256-Nreu2b8d4YCABFQyc69Zw1VtCxXDG8PJFPdq/8thSGY=",
-   "pom": "sha256-6u3bs8j7PFfLa29rvLNb3zFX3pQzGN/JaX1E1698XGM="
-  },
-  "org/springframework/data#spring-data-jpa-parent/3.4.4": {
-   "pom": "sha256-5ENpbkQx2iLDRLqqnOOQxmAwJWwFmNUDDGFYrFvxni4="
-  },
-  "org/springframework/data#spring-data-jpa/3.4.4": {
-   "jar": "sha256-FOHxgWUopL6VWYGQKuWSPWK5dOnW81Tn4l7KP3dLA9g=",
-   "pom": "sha256-4WoQ3RojDP8LCtbwOSDLuUM8hVN7jCujJhnTJcoMmIA="
-  },
-  "org/springframework/data/build#spring-data-build/3.4.4": {
-   "pom": "sha256-FpQ4zLn6cUyRWbPcR0LZN4xNJ9r6HBO/mH0K9mFCHrw="
-  },
-  "org/springframework/data/build#spring-data-parent/3.4.4": {
-   "pom": "sha256-xNKwHEdypqLrMSWbOcpccmVZgMUgv/3Wq6+W185MhfI="
-  },
-  "org/springframework/integration#spring-integration-bom/6.1.2": {
-   "pom": "sha256-0mxOaZYUSD15O82BeZxUTtpYlXYrSzGXFX7tAo7GL+c="
-  },
-  "org/springframework/integration#spring-integration-bom/6.4.3": {
-   "module": "sha256-eKT7QrIcbMErc1cvlWR2qYvYJztf8WLl9vsxt6qUolk=",
-   "pom": "sha256-CAzdoKJKOILsGygPsvoGw7Ck8ibqJxMOsJih3jWnoJg="
-  },
-  "org/springframework/pulsar#spring-pulsar-bom/1.2.4": {
-   "module": "sha256-11oIRNX4om9A6ZagK+qeCifczpf5AovyGGK3+3UIWJU=",
-   "pom": "sha256-eANokQLSMKDWAyyRQn8t7BGfa3abYbIWLhG3XkwOV/Q="
-  },
-  "org/springframework/restdocs#spring-restdocs-bom/3.0.0": {
-   "pom": "sha256-/8nEe+Wo60iO3pJozgiaeZyT6JT7G9P5QPYsRnpmEyM="
+  "org/springframework/boot#spring-boot-actuator-autoconfigure/3.4.5": {
+   "jar": "sha256-EHML0GA1vzpUbYW84NIg1Tqx6CQHwpir4QGoCnVIqzM=",
+   "module": "sha256-R+2kmOtTQ9kpXvtBz+v6aruKe4WWMg64vyzVU53RT2Q=",
+   "pom": "sha256-uxd4qxgTmxMMymT9u4KCvjeXS8MDqijfs2+6ks8Fw2o="
+  },
+  "org/springframework/boot#spring-boot-actuator/3.4.5": {
+   "jar": "sha256-QH3YfIlm4an0vTLNhOvuAZKPENHmAknYhLMrHQCijes=",
+   "module": "sha256-/+mDmdt8brLFw00VBSSgUqwLy+qyd8+ny7mNPBlFf5g=",
+   "pom": "sha256-meBJcm2foegwM4o8a9BFqaj71aPXO5RkxcLFiW+D24c="
+  },
+  "org/springframework/boot#spring-boot-autoconfigure/3.4.5": {
+   "jar": "sha256-0hvBzHog0EmICoUQFoVu4NGi41xVA9xhj929jUr6NkM=",
+   "module": "sha256-ksuEMVzI10yfhujFv4USMFE/YNivToPeuqrzbYosX1Q=",
+   "pom": "sha256-RfP7LoODEY8pmL7yjruw21P/o7A8rffhQBalD4pVpAk="
+  },
+  "org/springframework/boot#spring-boot-dependencies/3.4.5": {
+   "pom": "sha256-EOAJspHTC/IW92Dp3lQwFoTIXhL2vNKTmo3zxZmkmEU="
+  },
+  "org/springframework/boot#spring-boot-devtools/3.4.5": {
+   "jar": "sha256-xkYQPHYfUE1NA66eyiwU8uWdPxTeLTdyAARVep991xA=",
+   "module": "sha256-ifsz+DqyilVJwMRnmSczA+v1ROkxS7iXPD5xboLNljY=",
+   "pom": "sha256-56jQVBSRov8CU42GqAw+h9mz9CoyF1NtkM1Fl9GcrtM="
+  },
+  "org/springframework/boot#spring-boot-starter-actuator/3.4.5": {
+   "jar": "sha256-xEI+dtiVFdz7daQ7qcU0hJgtpe+XrTXNoj8K81P2feU=",
+   "module": "sha256-L/MPa742leBdkzqmr+8FlgBydOf5BXDxhWxHVvnqpRI=",
+   "pom": "sha256-v0pirgI+9/J0hUUJIL1NlZE7YX/Y7xZqSLuej+coDak="
+  },
+  "org/springframework/boot#spring-boot-starter-data-jpa/3.4.5": {
+   "jar": "sha256-Lxox3ZpHWldQ7lium91Q51/3Lhz7/lpnq4zU2fnKN+M=",
+   "module": "sha256-0fLQu2p5MkjCdLQmjzRtRXte6pcXeHE3ILHBzCM3B9Y=",
+   "pom": "sha256-0kexa7follZMF55YRtbqB7mHlQhXYLnnjXglPjT3/zA="
+  },
+  "org/springframework/boot#spring-boot-starter-jdbc/3.4.5": {
+   "jar": "sha256-TWaB+c2HRPYTWuQ1Ozpx5jql7NdnsaEEH4JZJ1wgJ8Y=",
+   "module": "sha256-iNN5pbb5tChh7OjDwjBpxqOXPYzGLvFK13YkaabrOn8=",
+   "pom": "sha256-oA9Z+iGWNi5jRnoKvc7MZb6kqYULTez9IbSsDv2xxc4="
+  },
+  "org/springframework/boot#spring-boot-starter-jetty/3.4.5": {
+   "jar": "sha256-nWiRyQS9t7Jxpbe8pUI8+b33AbUUaj0VKY8fWOxWAMA=",
+   "module": "sha256-9gnl+RMzFE/qAPJJaxCq9JPBK4+7tJOigQsYD1SVJaA=",
+   "pom": "sha256-JaYQzB/d8M8owDn+3vU7a2CdI0xE9jdGXsmAWhQvJhw="
+  },
+  "org/springframework/boot#spring-boot-starter-json/3.4.5": {
+   "jar": "sha256-x9OCKcxOlgqUS8Cm0Q4egXMbA7CICS0VQA9njzsAzLM=",
+   "module": "sha256-h8xJpgbldNYb/ZD4SfIG+SYaUvwK9HNfUSKpv4Dm8Gw=",
+   "pom": "sha256-Qpa7UVjcQBp1wvKO54h9zPx5ZYU9ZU9PzuZDxc8hjbU="
+  },
+  "org/springframework/boot#spring-boot-starter-logging/3.4.5": {
+   "jar": "sha256-0ZRJuqXaw33Xy9m4iJB+oxYg2LPbXe9xAuAJocxoxLU=",
+   "module": "sha256-co58/APEtOa4ZmBGMuu0fQzP5dp07G8VfykOnSCC92w=",
+   "pom": "sha256-KhkrknD/nmU/ZPNPfuDHJkg8ytGO3fK25JDK6Rx/iXk="
+  },
+  "org/springframework/boot#spring-boot-starter-mail/3.4.5": {
+   "jar": "sha256-573SFf7+sQJaG6t15Y8ebksq8FRMTAUS6aHjEHKUc74=",
+   "module": "sha256-R36TwBKj/VWPTIhYejL6TeBCu1IHOwuMe+qExesV5zk=",
+   "pom": "sha256-5vVXZFpvYGBBVFgsVN+r/NAEhiUu8WhXqkiaj81DvKw="
+  },
+  "org/springframework/boot#spring-boot-starter-oauth2-client/3.4.5": {
+   "jar": "sha256-K/0SWxS1H7+ARRvtFjeEf+Yzy6ZtFTv5XXZIH8tqozc=",
+   "module": "sha256-WzFPFndGoHNTbqCQRRAY2tXR0+4JNOF+gRT2eqK9rSs=",
+   "pom": "sha256-Cuq0L9MmlNvWuuSXAWC4do64+8uq4OtUJ09CjxOaTxw="
+  },
+  "org/springframework/boot#spring-boot-starter-parent/3.4.5": {
+   "pom": "sha256-Fos7OtVWRcT+MC9tnWEDE2GhqJEBqH+ZhDPdlSLS3FQ="
+  },
+  "org/springframework/boot#spring-boot-starter-security/3.4.5": {
+   "jar": "sha256-W63D0LX96YJY3L8RytfapWuGF2uBF38vEb8qnSpEHt8=",
+   "module": "sha256-AfALf7b1UsYCbAifSijZicHIJnia71w1xnhN+5OSbLY=",
+   "pom": "sha256-/7YtRp0z5K4JUjBMsLg78U3wD2d82e5/b89VHG3w1m8="
+  },
+  "org/springframework/boot#spring-boot-starter-test/3.4.5": {
+   "jar": "sha256-Tvo4g++TSPifMNN8LvNkjCtzSBGLegp281C15xh9ipY=",
+   "module": "sha256-/MvSuZhpE/g+/DT3xQ9hs8p9S5g69X1Tuj/yNyFOVKM=",
+   "pom": "sha256-imsMoLeVEMa7LtAJae+MXH/el7J+P3e8/Mav40tRogk="
+  },
+  "org/springframework/boot#spring-boot-starter-thymeleaf/3.4.5": {
+   "jar": "sha256-wpcbOUtw+PLRhSB7jmt73QxZcajM4FNRaoPP1KMR604=",
+   "module": "sha256-9Cq5utjGAWDWpf+o+ZTkttfx/aL1pAWqBc2/pvCOPsE=",
+   "pom": "sha256-gFHZkV8lZzjwYFtDC3nOUtla7Lap2ytnpJ5dy/9kxnc="
+  },
+  "org/springframework/boot#spring-boot-starter-tomcat/3.4.5": {
+   "module": "sha256-dc/XrX7EVU7s8Tjhgz8yIAo+mNz8sBJKcC7nJvMwbmE=",
+   "pom": "sha256-4CAMpBZn/guJWYcXAAtK6pEDhuKsI2XpLXrRswwlP5M="
+  },
+  "org/springframework/boot#spring-boot-starter-validation/3.4.5": {
+   "jar": "sha256-GnfcbnTkM0OttIL07QoA5U8DqlsOFaaG+Gb/FIwEh+Y=",
+   "module": "sha256-CGLM372Z6dRptD0TzmxxMfaG1AavHzdZPM/aZ2itoA8=",
+   "pom": "sha256-OiTVV3OfRlB8yx0nZZPqsIGdTQwBlL8qS0BYoTn4AGI="
+  },
+  "org/springframework/boot#spring-boot-starter-web/3.4.5": {
+   "jar": "sha256-otVlZ9ArCQQDLbBMeDAzM+aMC3VZqU5Uy3NPelbSoTI=",
+   "module": "sha256-RlF98t/gauj/HQiw57/XOYSpnI4J9Sq0BlQ9E3uKUfw=",
+   "pom": "sha256-A6hhiZ+JUNtM4km4oGf80jDDK/dTKgJLJrQWxT2dDvE="
+  },
+  "org/springframework/boot#spring-boot-starter/3.4.5": {
+   "jar": "sha256-L3xxixCmRkd2cF1P6oMgTw0g257rcST4hX/0KxScTzc=",
+   "module": "sha256-RK+16b7OaPuRPoRo1HnXuyjYwsj3KS1+dOu/5YxZMSM=",
+   "pom": "sha256-a9hK2PBSsnRoPQ+2/gt6hYgI+XyX2zs/BFuBmbI6cRU="
+  },
+  "org/springframework/boot#spring-boot-test-autoconfigure/3.4.5": {
+   "jar": "sha256-tPKifHUyd9HEmrzD2HT1AqzwwtzSVoQWYXqnnE8e34E=",
+   "module": "sha256-NJpPiFe5W4y1XTA5oNyKnPdmvKakqdeuDz/fY0KDRco=",
+   "pom": "sha256-6wTd5yXDJVs4Qvrbldxqt5nTRpfC/vPk1PlXPRjxnT0="
+  },
+  "org/springframework/boot#spring-boot-test/3.4.5": {
+   "jar": "sha256-XSBg2SPaMwy8Be3TF0SWpRRO4+3aQkx4UzjYjHs7ARQ=",
+   "module": "sha256-fXwJl30nJMw8B3Ugh7CopG23MHCWf9413lRzjuom1Zk=",
+   "pom": "sha256-oZvMdRsvRNHii/TyYG2ew2XZQBfpUD6oTLkcc/UdjZo="
+  },
+  "org/springframework/boot#spring-boot/3.4.5": {
+   "jar": "sha256-CaxpBuLQOMLihrZxtKMMr7ugajrezd1N7UJvyhErl+4=",
+   "module": "sha256-2rp5y6Ryb5yTNDZ5FF6ogyIRco/WMi4bxaorRvetf9c=",
+   "pom": "sha256-NEnV4z6/N5Yc9K6Mm1BQnLHQHz2HuCa+1+F5uw6j4e4="
+  },
+  "org/springframework/cloud#spring-cloud-dependencies-parent/4.2.1": {
+   "pom": "sha256-ktuXOlcqL1nZIAYhy4EPPShvPfaG4nGCHzgAQgApjk0="
+  },
+  "org/springframework/cloud#spring-cloud-function-dependencies/4.2.2": {
+   "pom": "sha256-JdZFU6d/QWigqkVELGYwQ5V50WBK79Ba66F37gdhE3g="
+  },
+  "org/springframework/data#spring-data-bom/2024.1.5": {
+   "pom": "sha256-bHj3zLo/vj0oCm6zvMujJ7pSgEFKV+5Wp92smkU6NHA="
+  },
+  "org/springframework/data#spring-data-commons/3.4.5": {
+   "jar": "sha256-eQuos6oIgwG4z6etb/EfEyb8YVdc7+Fj4zgXpHHiKuM=",
+   "pom": "sha256-gRKQcd10pN90MKpO9m0yp//k/WIQ/cwjh9x1YuQ+xE0="
+  },
+  "org/springframework/data#spring-data-jpa-parent/3.4.5": {
+   "pom": "sha256-74pPEtQCX3ErbqSYzg79bfrVuESWwXJ5moKdyyTlgbs="
+  },
+  "org/springframework/data#spring-data-jpa/3.4.5": {
+   "jar": "sha256-l4XVoCUgcpjBi1wXFmX0lZ1kKjj3R0EqUAwxBBJmgB0=",
+   "pom": "sha256-FmkqkhfA55ORuJsc4dFFP10e8GxOTDNfv0OxUkapN4M="
+  },
+  "org/springframework/data/build#spring-data-build/3.4.5": {
+   "pom": "sha256-mhxk1lFiSQxBH3//Mfde6bidl6nbLk/pz50LnmysZYs="
+  },
+  "org/springframework/data/build#spring-data-parent/3.4.5": {
+   "pom": "sha256-sGCQrJhCmgLZErec9C6Ttl3Vxh5u3tFfl5LbDSy5Y8o="
+  },
+  "org/springframework/integration#spring-integration-bom/6.4.4": {
+   "module": "sha256-D6CLhB/i8mhTuNOlg2fTtuzljR1ILi2URVZBBrvygQE=",
+   "pom": "sha256-ovWQl7eLrRKBfP08iWazgRCGz18hsalZwTkgQOIDxrs="
+  },
+  "org/springframework/pulsar#spring-pulsar-bom/1.2.5": {
+   "module": "sha256-KUMO4wI07swPESLzedtY1gRxayhCc9Ld6pLscu8XqI0=",
+   "pom": "sha256-hUNszF1lL+2CJ9JXtx1gtbW1BDjxcoLAGfEA9suIuKg="
   },
   "org/springframework/restdocs#spring-restdocs-bom/3.0.3": {
    "pom": "sha256-BqUY6ZcWnX7d821cOtwAQOKThnvfofFo3al4QL0Pb3Y="
@@ -2386,75 +2378,65 @@
    "module": "sha256-eRpwg4XuOGguCJQeRFffivCdxuZWxUVhF91pH9DvNW4=",
    "pom": "sha256-kcopmCCxmXYQcGDwwsagsPRftd8MuZOvC31Opd4x6hY="
   },
-  "org/springframework/security#spring-security-bom/6.1.2": {
-   "module": "sha256-HMJ40imEfP7hLpBd9w5W5W4eo2m+LKd3S/u60EtbMos=",
-   "pom": "sha256-P0nGqe8bTNCnKRAzAyshnLkmzIPX3KlutclyzSQnI44="
-  },
-  "org/springframework/security#spring-security-bom/6.4.4": {
-   "module": "sha256-qOtMz9NfTa56PwqReln3SCjniYenROdD0GnOVX3FTmQ=",
-   "pom": "sha256-gv5qePWLA683DDc2NN0a3USD7tw4ELhGpPlJaGl9X5o="
-  },
-  "org/springframework/security#spring-security-config/6.4.4": {
-   "jar": "sha256-8T8jZbSvQbM+QK9lcBTbdz3oWNhMdPNMmtpHHJb5wWk=",
-   "module": "sha256-A5Fel4GjWAuBxkuTNzI5Ba5HKmthZWWq6SEQd1Z25GM=",
-   "pom": "sha256-VaDxS3ukEE/lmVGCN9B+zVqxUHCFB1UYj57lX7OJ3WE="
-  },
-  "org/springframework/security#spring-security-core/6.4.4": {
-   "jar": "sha256-2ffKVZ7K3AcAVV/BbL1Mi9+77dJHT1/R8MQpvtlGZY0=",
-   "module": "sha256-kD4+6mRHlchaZc3k/BPIuow2fqJCUsaKUvkt3Qp2HQc=",
-   "pom": "sha256-8gIi/vESbaPnKf3dIFU1WtlJhl3XAbHDPM7C/7eK57I="
-  },
-  "org/springframework/security#spring-security-crypto/6.4.4": {
-   "jar": "sha256-YrNCS+Yg5FcUalGj2pqoeO6YdGZ80kmNcwhag5TTaUA=",
-   "module": "sha256-204pLvMQAIHc2TOLCcs+lKE71vqV3t/gIy9olsksvXg=",
-   "pom": "sha256-ebual+pdPEX9xHMepqxpssL//0wTwjQfWFA6S2ojsc4="
-  },
-  "org/springframework/security#spring-security-oauth2-client/6.4.4": {
-   "jar": "sha256-K71c0xh7cLOS2SgIwmbMJJDQb+mkyQodarNn+6zhELg=",
-   "module": "sha256-gwD0FCVeqGmZ5fIwxIzHG58bH4j77x1vb/zCe823YAs=",
-   "pom": "sha256-EM/PVBFACsmFaADcUIP4oaYTbOENCTZCCWzPb1vcatc="
-  },
-  "org/springframework/security#spring-security-oauth2-core/6.4.4": {
-   "jar": "sha256-cLfRUUKU8Ni16gZ4JTA7yZS/iw/DmiUEb6UWBYfoa3U=",
-   "module": "sha256-RlW0afpNdYzzIU2JUYxF5A8q9rHQTN6Eh558Xj4nzFY=",
-   "pom": "sha256-u3hbA6cUq7bMNlhcWoBdSx6xmDKIYMrECM+zcpWHreo="
-  },
-  "org/springframework/security#spring-security-oauth2-jose/6.4.4": {
-   "jar": "sha256-vGXW6EYjUj7mtTNK6uuUBPm9aUuL5eSfkfgJN2Pa+jw=",
-   "module": "sha256-HRq3Bw2lHv4sPZVGoo9hibLGuYTdpA5aD1AtdbvcN8E=",
-   "pom": "sha256-3g7o1az46wXuqbD7IvcLgDrH0aVdGERx3lcgB3m3G0U="
-  },
-  "org/springframework/security#spring-security-saml2-service-provider/6.4.4": {
-   "jar": "sha256-s0NAkF+aWL1xqAWiyk9O0zHjzPbEFlaLSzzTI5Lk0bA=",
-   "module": "sha256-9/AoBxl7+u4OrrDk5VsmgaoPowXjFulAV+22NW8QOO4=",
-   "pom": "sha256-cfS6/m2dsuoxZGq3BuIQuu7cNElJWtanmQ5jOs9O9WI="
-  },
-  "org/springframework/security#spring-security-web/6.4.4": {
-   "jar": "sha256-dwXuw0yGYH0+LIGWXSBYT6RoGbrzEao+k4He677OuaQ=",
-   "module": "sha256-9WsRnHRd70ctreao+y/RVMd1X4Etk4CQ0j60f2eJdYc=",
-   "pom": "sha256-+uhgUYPsCNRbZj6xaILBLahuLROhNisEiKuX5ZU6Z3s="
-  },
-  "org/springframework/session#spring-session-bom/3.1.1": {
-   "module": "sha256-1pUWyPsAHxEYTRTC/WPXiiXTt3H27w40+UMFo+/cYyc=",
-   "pom": "sha256-yKH2TVmHtfeggnybjVe/dSegTYM/7o7EXlKD7kKTwV0="
-  },
-  "org/springframework/session#spring-session-bom/3.4.2": {
-   "module": "sha256-3AEv25HkBdv3qVLsLS0D4iZ7pEhT0QvFjDjejTLnLU4=",
-   "pom": "sha256-a8HJfa9sj0A18oPW84lXkmEWWl17PfcxjYduB/iTEco="
-  },
-  "org/springframework/session#spring-session-core/3.4.2": {
-   "jar": "sha256-oGS3BNzAq8kkctm9LJgVlXdkfjn749VRLLtykANULyw=",
-   "module": "sha256-A02zA9rMLOu/2//SCtgR4CxzfElHx9A3Ja9HLPO/jkY=",
-   "pom": "sha256-3kg0+gkVeP2a5IGlrK2oqirJc1a30A30y4txM22z+IA="
-  },
-  "org/springframework/ws#spring-ws-bom/4.0.12": {
-   "pom": "sha256-z4sPmYxvuuDkUByT8WuEXLoTqsVZNA8RF7j5K8+G6RI="
-  },
-  "org/springframework/ws#spring-ws-bom/4.0.5": {
-   "pom": "sha256-8OjPCyFD18APnTYVoZy7cPI+Qy+B8OcCi91a0/KBo/w="
-  },
-  "org/testcontainers#testcontainers-bom/1.18.3": {
-   "pom": "sha256-l0dtYsuLXM/NHLrmkmHEk3v36BtWUw2oKmZJ4w3DHMw="
+  "org/springframework/security#spring-security-bom/6.4.5": {
+   "module": "sha256-4bGUPRNCiO4GUEPbsXrQ6NoPAH9jpfhbyUPtkkTILpE=",
+   "pom": "sha256-yI3hiaFUzHFGAuF3B35AcdPIkCYoZDUXzRJIq1pTkOo="
+  },
+  "org/springframework/security#spring-security-config/6.4.5": {
+   "jar": "sha256-6SbePQ+rOmE48+X5XRP/gi3L0aLQkGeHd4cQvKogpSc=",
+   "module": "sha256-XnKHizKEv3ghJ8N9OhfhQO6HcoRruhK0qMLBsKstOx4=",
+   "pom": "sha256-XZaqw8rjhuhHwIocZ2OXINMXaBh6iE0gXoiUtgeEDlE="
+  },
+  "org/springframework/security#spring-security-core/6.4.5": {
+   "jar": "sha256-aecfKiEq5I/iP2aMi47d4oMLJHvN4xjY5DmX5eECBYY=",
+   "module": "sha256-1s6csBUmUo5TolWna14OuNZ8AwvOL+vLISqPAm5iz1c=",
+   "pom": "sha256-swp8RuFRvS/aYcNqFGworiay0Eq+6QNRo9WjAHtckUs="
+  },
+  "org/springframework/security#spring-security-crypto/6.4.5": {
+   "jar": "sha256-gYd3YQypJbnZjqmy2aEcAcsPin4szyejDZQ0B2jQ09c=",
+   "module": "sha256-HgMuGan43xRJ4y6oh9vG0c9hprtfX6TAHueB1ekb0YU=",
+   "pom": "sha256-jzttZK5xwTUzRX35OGWU00/vw/8iami9Ma7reSTR9v0="
+  },
+  "org/springframework/security#spring-security-oauth2-client/6.4.5": {
+   "jar": "sha256-lxYl8VQQeX6YAlcYJb34EWum3HSeYhQc8iDdi2XaxAc=",
+   "module": "sha256-Z3BVg+TFleCG98ABoQLrlyC5UpsuieJn4QR0R26jpQA=",
+   "pom": "sha256-1j7IdYBqbKnGPohlayBCaJWJS0GdXZMADb1I/hVh5b0="
+  },
+  "org/springframework/security#spring-security-oauth2-core/6.4.5": {
+   "jar": "sha256-xiJWLLv5mP44W2EwiExhCtrG8bk17hIODQktn2vX7Z0=",
+   "module": "sha256-Ph88ImZMWaEJhzZSkG/rn5YVepqDSpA8YWZXXqub4l0=",
+   "pom": "sha256-fl2LJsP0bMxofUv6PMiljHy+eQmzjO8Bp8cDVThXpjg="
+  },
+  "org/springframework/security#spring-security-oauth2-jose/6.4.5": {
+   "jar": "sha256-PrS5JZbk2eTlf5aHRHGzAuvfcq7fD6GZHMYSIgutBZ4=",
+   "module": "sha256-YmqZsnVMPzeWkCwDvJvTgH71Eyjq+jYO3si/5BG0aUo=",
+   "pom": "sha256-+yLFhwHa6nPWSvstJTGZwaPmcD1g/grq6+HM6O99l+o="
+  },
+  "org/springframework/security#spring-security-saml2-service-provider/6.4.5": {
+   "module": "sha256-0ZTZJW5P4MaTG/L01Jag9ZZOamwnzhgvmZEaE2oFAks=",
+   "pom": "sha256-RJQgjevYVM1soIyhJZGZeF42J7S1iCRp/Z32EsVtiO8="
+  },
+  "org/springframework/security#spring-security-saml2-service-provider/6.5.0": {
+   "jar": "sha256-B4jz+3r60wvcHGl3P6wtUvCtI331yVCsCyFneLjCsoU=",
+   "module": "sha256-AUnPhM2gSLlrNd2Lf0Vz28C1NeDc/8k3RTM4qGViO1U=",
+   "pom": "sha256-Fk+iW7upOpMuGdjx1vJQaqePhbJe+OWao7FXZYOi1Ws="
+  },
+  "org/springframework/security#spring-security-web/6.4.5": {
+   "jar": "sha256-BjHLVaLD/FEhxeMyoPcI2fjUuixTqYyWTTqwTa692jE=",
+   "module": "sha256-LrIW7uCvCo2OsRXlJWHFoG9JvI4G5rkrhT1kFzIL+f4=",
+   "pom": "sha256-ZcxvY3ZHm3vwnf275PreADy8YVW6fB8iZMGFqavZdWE="
+  },
+  "org/springframework/session#spring-session-bom/3.4.3": {
+   "module": "sha256-zn7fQg1Kkebfrg8P6Ld/jKq3pCa3ErH5hyTjiVvQ5KQ=",
+   "pom": "sha256-cJfeozK7onrcP2k0pzIJOS/zznH/VcQEyhI1TffA2CM="
+  },
+  "org/springframework/session#spring-session-core/3.4.3": {
+   "jar": "sha256-nEZXJ1sR849z6/PFP0yj8Vq0HqvZIV7dEj04hL4dUaY=",
+   "module": "sha256-WagEDUvRYpnJLqLxVxH4gfJccoqvlGAqnHl+Fg1i2SQ=",
+   "pom": "sha256-YeRcqQ3pMx8rXLTtU5qYkUfKLL9kTuyz+uiAlaxyLsM="
+  },
+  "org/springframework/ws#spring-ws-bom/4.0.13": {
+   "pom": "sha256-DJwCm7nt2NrMGCCZAxjkju+/6htETbhyF0Wr3QFJFQ8="
   },
   "org/testcontainers#testcontainers-bom/1.20.4": {
    "pom": "sha256-oVFHwtqO3sE0AdHT5qCgG2Gea2e2bBA1ks7zpwzB7Ik="
@@ -2488,9 +2470,13 @@
    "jar": "sha256-WXz4fVsaTzhbnRzsl0t7SDq7PuhfxbP4tir45L7JXCw=",
    "pom": "sha256-AgOVYrsyfVQcDwUHZ+kYmPo4l0eSZojMITvRG8dRJ9E="
   },
-  "org/webjars#swagger-ui/5.2.0": {
-   "jar": "sha256-x7hZO4W+yIujqoGQudsk2a7a8CyVmqOMMu3WpkO8k9Q=",
-   "pom": "sha256-n0iJORwtkGWjTpc9CURMnMycPMASGDNgQ8Umuqe5BgA="
+  "org/webjars#swagger-ui/5.21.0": {
+   "jar": "sha256-/yhIgGQBi5iAkvyQB2+cHvFbHthcz9qD7XrJHV3INa4=",
+   "pom": "sha256-SzvAAKRPzOtAwwVa1WaRatRBBF2IBEADltUkcLgOOEw="
+  },
+  "org/webjars#webjars-locator-lite/1.0.1": {
+   "jar": "sha256-ohbBATefZlS9ZeUL8snYo1dbx9bo3iiYKGrEnFbZrpk=",
+   "pom": "sha256-AOcjdg/XYrWY0FFyTpNK9xRfrontoVNnHIk06BG0Cyw="
   },
   "org/xmlunit#xmlunit-core/2.10.0": {
    "jar": "sha256-P4mwpinT2cymbhX43eXglHhS+kQXK8d+om7fluPk/Pg=",
diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
index 79ff7136e697..5219e1424738 100644
--- a/pkgs/by-name/st/stirling-pdf/package.nix
+++ b/pkgs/by-name/st/stirling-pdf/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "stirling-pdf";
-  version = "0.45.0";
+  version = "0.46.2";
 
   src = fetchFromGitHub {
     owner = "Stirling-Tools";
     repo = "Stirling-PDF";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-F7iTdFIH1OilRj8ZETd0woxB+mqOJsMKvVwlUi3/XcE=";
+    hash = "sha256-TVKU3OR5MfyYUoGPuEiHmuENSFdxcnJKE5MdJz83zn8=";
   };
 
   patches = [
diff --git a/pkgs/by-name/st/stirling-pdf/remove-props-file-timestamp.patch b/pkgs/by-name/st/stirling-pdf/remove-props-file-timestamp.patch
index 8602345ac1d7..5abca31d449a 100644
--- a/pkgs/by-name/st/stirling-pdf/remove-props-file-timestamp.patch
+++ b/pkgs/by-name/st/stirling-pdf/remove-props-file-timestamp.patch
@@ -2,11 +2,10 @@ diff --git a/build.gradle b/build.gradle
 index e12cbd3..094a219 100644
 --- a/build.gradle
 +++ b/build.gradle
-@@ -173,6 +173,7 @@ task writeVersion {
-     def props = new Properties()
-     props.setProperty('version', version)
-     props.store(propsFile.newWriter(), null)
-+    propsFile.text = propsFile.readLines().tail().join('\n')
+@@ -570,6 +570,7 @@ task writeVersion {
+         def props = new Properties()
+         props.setProperty("version", version)
+         props.store(propsFile.newWriter(), null)
++        propsFile.text = propsFile.readLines().tail().join('\n')
+     }
  }
- 
- swaggerhubUpload {
